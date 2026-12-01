defmodule Wabanex.IMCTest do
  @moduledoc """
  Testes do cálculo do IMC a partir de arquivos CSV.
  """

  use ExUnit.Case, async: true

  alias Wabanex.IMC

  @arquivo "priv/imc_data/exemplo_imc.csv"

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

    test "devolve erro quando o arquivo não existe" do
      assert {:error, _motivo} = IMC.calculate(%{"filename" => "priv/imc_data/inexistente.csv"})
    end
  end
end
