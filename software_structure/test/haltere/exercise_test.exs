defmodule Haltere.ExerciseTest do
  @moduledoc """
  Testes das regras de validação do exercício.
  """

  use Haltere.DataCase, async: true

  alias Haltere.Exercise

  @params_validos %{
    "name" => "Supino reto",
    "protocol_description" => "3 séries de 10 repetições",
    "repetitions" => "10",
    "youtube_video_url" => "https://youtu.be/exemplo"
  }

  describe "changeset/2" do
    test "monta um changeset válido com todos os parâmetros" do
      changeset = Exercise.changeset(%Exercise{}, @params_validos)

      assert changeset.valid?
      assert changeset.changes.name == "Supino reto"
      assert changeset.changes.repetitions == "10"
    end

    test "exige nome, protocolo, repetições e vídeo" do
      changeset = Exercise.changeset(%Exercise{}, %{})

      refute changeset.valid?

      assert %{
               name: ["can't be blank"],
               protocol_description: ["can't be blank"],
               repetitions: ["can't be blank"],
               youtube_video_url: ["can't be blank"]
             } = errors_on(changeset)
    end
  end
end
