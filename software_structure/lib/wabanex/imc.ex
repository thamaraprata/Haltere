defmodule Wabanex.IMC do
  @moduledoc """
  Cálculo do Índice de Massa Corporal (IMC) a partir de arquivos CSV.

  O arquivo tem uma linha por aluno, no formato `nome,altura_em_metros,peso_em_kg`:

      Ana,1.60,60.0
      Bruno,1.75,70.0

  Linhas vazias ou malformadas são ignoradas, de modo que um arquivo com
  sujeira no final não derruba o processamento inteiro.
  """

  @doc """
  Calcula o IMC de cada aluno presente no arquivo informado.

  Recebe um mapa com a chave `"filename"` e devolve `{:ok, mapa_imc}` com o IMC
  de cada aluno indexado pelo nome, ou `{:error, motivo}` quando o arquivo não
  pode ser lido.

  ## Exemplos

      iex> IMC.calculate(%{"filename" => "priv/imc_data/exemplo_imc.csv"})
      {:ok, %{"Ana" => 23.437499999999996, ...}}
  """
  @spec calculate(map()) :: {:ok, map()} | {:error, binary()}
  def calculate(%{"filename" => filename}) when is_binary(filename) do
    with {:ok, content} <- read_file(filename) do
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
