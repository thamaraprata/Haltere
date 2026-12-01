defmodule HaltereWeb.HealthController do
  @moduledoc """
  Endpoint de saúde da aplicação, usado pela pipeline de CI/CD para verificar
  que a versão implantada está no ar e respondendo.
  """

  use HaltereWeb, :controller

  def index(conn, _params) do
    conn
    |> put_status(:ok)
    |> json(%{status: "ok", app: "haltere", version: Application.spec(:haltere, :vsn)})
  end
end
