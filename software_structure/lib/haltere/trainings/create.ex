defmodule Haltere.Trainings.Create do
  alias Haltere.{Repo, Training}

  def call(params) do
    params
    |>Training.changeset()
    |>Repo.insert()
  end

end
