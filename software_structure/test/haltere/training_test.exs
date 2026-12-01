defmodule Haltere.TrainingTest do
  @moduledoc """
  Testes das regras de validação do treinamento.
  """

  use Haltere.DataCase, async: true

  alias Haltere.Training

  @params_validos %{
    "start_date" => "2026-01-01",
    "end_date" => "2026-12-31",
    "user_id" => "3f2b1c4d-0000-0000-0000-000000000000"
  }

  describe "changeset/1" do
    test "monta um changeset válido com todos os parâmetros" do
      changeset = Training.changeset(@params_validos)

      assert changeset.valid?
      assert changeset.changes.start_date == ~D[2026-01-01]
      assert changeset.changes.end_date == ~D[2026-12-31]
    end

    test "exige as datas e o usuário" do
      changeset = Training.changeset(%{})

      refute changeset.valid?

      assert %{
               start_date: ["can't be blank"],
               end_date: ["can't be blank"],
               user_id: ["can't be blank"]
             } = errors_on(changeset)
    end
  end
end
