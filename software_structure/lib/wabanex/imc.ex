defmodule Wabanex.IMC do
  @moduledoc """
  Cálculo do Índice de Massa Corporal (IMC) a partir de arquivos CSV.

  O arquivo tem uma linha por aluno, no formato `nome,altura_em_metros,peso_em_kg`:

      Ana,1.60,60.0
      Bruno,1.75,70.0

  Linhas vazias ou malformadas são ignoradas, de modo que um arquivo com
  sujeira no final não derruba o processamento inteiro.
  """

  @data_dir Application.compile_env(:wabanex, :imc_data_dir, "priv/imc_data")

  @doc """
  Calcula o IMC de cada aluno presente no arquivo informado.

  Recebe um mapa com a chave `"filename"` e devolve `{:ok, mapa_imc}` com o IMC
  de cada aluno indexado pelo nome, ou `{:error, motivo}` quando o arquivo não
  pode ser lido.

  O `"filename"` precisa ser apenas o NOME de um arquivo `.csv` dentro do
  diretório configurado em `:imc_data_dir`. Qualquer caminho com diretório
  (absoluto ou com "..") é recusado, o que impede a leitura arbitrária de
  arquivos do servidor.

  ## Exemplos

      iex> IMC.calculate(%{"filename" => "priv/imc_data/exemplo_imc.csv"})
      {:ok, %{"Ana" => 23.437499999999996, ...}}
  """
  @spec calculate(map()) :: {:ok, map()} | {:error, binary()}
  def calculate(%{"filename" => filename}) when is_binary(filename) do
    with {:ok, path} <- safe_path(filename),
         {:ok, content} <- read_file(path) do
      {:ok, parse(content)}
    end
  end

  def calculate(_params), do: {:error, "Invalid parameters"}

  @doc """
  Calcula o IMC a partir da altura (em metros) e do peso (em quilogramas).

  Fórmula: `peso / (altura * altura)`.
  """
  @spec calculate_imc(float(), float()) :: float()
  def calculate_imc(height, weight) when height > 0, do: weight / (height * height)

  defp safe_path(filename) do
    base = Path.basename(filename)

    cond do
      base != filename -> {:error, "Invalid filename"}
      not String.ends_with?(base, ".csv") -> {:error, "Only .csv files are accepted"}
      true -> {:ok, Path.join(@data_dir, base)}
    end
  end

  # O caminho já foi validado em safe_path/1: é apenas o nome de um arquivo
  # .csv dentro de :imc_data_dir, sem diretório e sem "..". A análise
  # heurística do Sobelow não acompanha essa validação.
  # sobelow_skip ["Traversal.FileModule"]
  defp read_file(filename) do
    case File.read(filename) do
      {:ok, content} -> {:ok, content}
      {:error, _reason} -> {:error, "Error while opening the file"}
    end
  end

  defp parse(content) do
    content
    |> String.replace("\r", "", global: true)
    |> String.split("\n")
    |> Enum.flat_map(&parse_line/1)
    |> Map.new()
  end

  defp parse_line(line) do
    case parse_values(line) do
      {:ok, {name, height, weight}} -> [{name, calculate_imc(height, weight)}]
      :error -> []
    end
  end

  defp parse_values(line) do
    case String.split(String.trim(line), ",") do
      [name, height, weight] ->
        with {height, ""} <- Float.parse(height),
             {weight, ""} <- Float.parse(weight),
             true <- height > 0 do
          {:ok, {name, height, weight}}
        else
          _ -> :error
        end

      _ ->
        :error
    end
  end
end
