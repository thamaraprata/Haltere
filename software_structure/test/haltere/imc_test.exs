defmodule Haltere.IMCTest do
  @moduledoc """
  Testes do cálculo do IMC a partir de arquivos CSV.
  """

  use ExUnit.Case, async: true

  alias Haltere.IMC

  @arquivo "exemplo_imc.csv"
  @arquivo_sujo "imc_com_linhas_invalidas.csv"

  describe "calculate/1" do
    test "calcula o IMC de cada aluno presente no arquivo" do
      assert {:ok, imcs} = IMC.calculate(%{"filename" => @arquivo})
      assert map_size(imcs) == 5

      assert_in_delta imcs["Ana"], 23.4375, 0.0001
      assert_in_delta imcs["Bruno"], 22.8571428571, 0.0001
      assert_in_delta imcs["Carla"], 26.2345679012, 0.0001
      assert_in_delta imcs["Diego"], 23.0400201994, 0.0001
      assert_in_delta imcs["Elisa"], 24.8970602317, 0.0001
    end

    test "ignora linhas vazias e malformadas" do
      assert {:ok, imcs} = IMC.calculate(%{"filename" => @arquivo_sujo})
      assert map_size(imcs) == 3

      assert_in_delta imcs["Ana"], 23.4375, 0.0001
      assert_in_delta imcs["Bruno"], 22.8571428571, 0.0001
      assert_in_delta imcs["Carla"], 26.2345679012, 0.0001
    end

    test "devolve erro quando o arquivo não existe" do
      assert {:error, _motivo} = IMC.calculate(%{"filename" => "inexistente.csv"})
    end

    test "devolve erro quando os parâmetros são inválidos" do
      assert {:error, "Invalid parameters"} = IMC.calculate(%{})
    end

    test "recusa caminhos com diretório, bloqueando directory traversal" do
      assert {:error, "Invalid filename"} =
               IMC.calculate(%{"filename" => "../../../../etc/passwd"})

      assert {:error, "Invalid filename"} = IMC.calculate(%{"filename" => "/etc/passwd"})

      assert {:error, "Invalid filename"} =
               IMC.calculate(%{"filename" => "priv/imc_data/exemplo_imc.csv"})
    end

    test "recusa arquivos que não sejam CSV" do
      assert {:error, "Only .csv files are accepted"} =
               IMC.calculate(%{"filename" => "config.exs"})
    end
  end

  describe "calculate_imc/2" do
    test "aplica a fórmula peso / (altura * altura)" do
      assert IMC.calculate_imc(1.6, 60.0) == 60.0 / (1.6 * 1.6)
    end
  end
end
