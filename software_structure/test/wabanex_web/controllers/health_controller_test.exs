defmodule WabanexWeb.HealthControllerTest do
  @moduledoc """
  Testes do endpoint de saúde da aplicação.
  """

  use WabanexWeb.ConnCase, async: true

  describe "GET /api/health" do
    test "devolve 200 e o status da aplicação", %{conn: conn} do
      conn = get(conn, "/api/health")

      assert %{"status" => "ok", "app" => "haltere"} = json_response(conn, 200)
    end
  end
end
