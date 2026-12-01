defmodule WabanexWeb.IMCController do
  @moduledoc """
  Controller REST que expõe o cálculo do IMC a partir de um arquivo CSV.

  `GET /api?filename=<arquivo>` devolve o IMC de cada aluno presente no
  arquivo. O arquivo precisa estar no diretório de dados configurado.
  """

  use WabanexWeb, :controller

  alias Wabanex.IMC

  def index(conn, params) do
    params
    |> IMC.calculate()
    |> handle_response(conn)
  end

  defp handle_response({:ok, result}, conn), do: render_response(conn, result, 200)

  defp handle_response({:error, result}, conn), do: render_response(conn, result, 400)

  defp render_response(conn, result, status) do
    conn
    |> put_status(status)
    |> json(%{result: result})
  end
end
