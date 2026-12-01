defmodule Haltere.Trainings.Create do
  @moduledoc """
  Caso de uso de criação de um treinamento.

  Recebe os parâmetros da mutation `createTraining` e persiste o treinamento
  junto com os exercícios associados.
  """
  alias Haltere.{Repo, Training}

  def call(params) do
    params
    |> Training.changeset()
    |> Repo.insert()
  end
end
