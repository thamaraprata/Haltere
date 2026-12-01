defmodule Haltere.Release do
  @moduledoc """
  Tarefas executadas fora do runtime da aplicação, usadas pelo release OTP.

  `migrate/0` é executada pelo `release_command` do Fly.io antes do start da
  aplicação, garantindo que o esquema do banco esteja atualizado.
  """

  @app :haltere

  def migrate do
    load_app()

    for repo <- repos() do
      {:ok, _, _} = Ecto.Migrator.with_repo(repo, &Ecto.Migrator.run(&1, :up, all: true))
    end

    :ok
  end

  def rollback(repo, version) do
    load_app()
    {:ok, _, _} = Ecto.Migrator.with_repo(repo, &Ecto.Migrator.run(&1, :down, to: version))
    :ok
  end

  defp repos do
    Application.fetch_env!(@app, :ecto_repos)
  end

  defp load_app do
    Application.load(@app)
  end
end
