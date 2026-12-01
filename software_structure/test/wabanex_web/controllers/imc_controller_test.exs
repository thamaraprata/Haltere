defmodule WabanexWeb.IMCControllerTest do
  @moduledoc """
  Testes do endpoint REST de cálculo do IMC.
  """

  use WabanexWeb.ConnCase, async: true

  @arquivo "priv/imc_data/exemplo_imc.csv"

  describe "GET /api" do
    test "devolve 200 e o IMC de cada aluno", %{conn: conn} do
      conn = get(conn, "/api", %{"filename" => @arquivo})

      assert %{
               "result" => %{
                 "Ana" => 23.437499999999996,
                 "Bruno" => 22.857142857142858,
                 "Carla" => 26.234567901234566,
                 "Diego" => 23.04002019946976,
                 "Elisa" => 24.897060231734173
               }
             } = json_response(conn, 200)
    end

    test "devolve 400 quando o arquivo não existe", %{conn: conn} do
      conn = get(conn, "/api", %{"filename" => "priv/imc_data/inexistente.csv"})

      assert %{"result" => "Error while opening the file"} = json_response(conn, 400)
    end
  end
end
