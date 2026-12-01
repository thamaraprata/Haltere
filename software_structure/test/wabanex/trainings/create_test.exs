defmodule Wabanex.Trainings.CreateTest do
  @moduledoc """
  Testes da criação de treinamentos.
  """

  use Wabanex.DataCase, async: true

  alias Wabanex.Repo
  alias Wabanex.Trainings.Create
  alias Wabanex.User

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

      assert {:ok, %Wabanex.Training{} = training} = Create.call(params)
      assert training.user_id == user.id
      assert [%Wabanex.Exercise{} = exercise] = training.exercises
      assert exercise.name == "Supino reto"
    end

    test "devolve changeset com erros quando os parâmetros são inválidos" do
      assert {:error, %Ecto.Changeset{} = changeset} = Create.call(%{})
      refute changeset.valid?
    end
  end
end
