defmodule Haltere.Trainings.CreateTest do
  @moduledoc """
  Testes da criação de treinamentos.
  """

  use Haltere.DataCase, async: true

  alias Haltere.Repo
  alias Haltere.Trainings.Create
  alias Haltere.User

  setup do
    {:ok, user} =
      User.changeset(%{
        "name" => "Ana Souza",
        "email" => "ana.souza@exemplo.com",
        "password" => "senha123"
      })
      |> Repo.insert()

    %{user: user}
  end

  describe "call/1" do
    test "cria o treinamento com os exercícios associados", %{user: user} do
      params = %{
        "start_date" => "2026-01-01",
        "end_date" => "2026-12-31",
        "user_id" => user.id,
        "exercises" => [
          %{
            "name" => "Supino reto",
            "protocol_description" => "3 séries de 10 repetições",
            "repetitions" => "10",
            "youtube_video_url" => "https://youtu.be/exemplo"
          }
        ]
      }

      assert {:ok, %Haltere.Training{} = training} = Create.call(params)
      assert training.user_id == user.id
      assert [%Haltere.Exercise{} = exercise] = training.exercises
      assert exercise.name == "Supino reto"
    end

    test "devolve changeset com erros quando os parâmetros são inválidos" do
      assert {:error, %Ecto.Changeset{} = changeset} = Create.call(%{})
      refute changeset.valid?
    end
  end
end
