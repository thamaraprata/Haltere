defmodule Haltere.Training do
  @moduledoc """
  Esquema de treinamento atribuído a um aluno.

  Um treinamento tem um período (`start_date`/`end_date`), pertence a um
  usuário e reúne os exercícios aplicados.
  """

  use Ecto.Schema
  import Ecto.Changeset

  alias Haltere.{Exercise, User}

  @fields [:end_date, :start_date, :user_id]
  @primary_key {:id, :binary_id, autogenerate: true}
  @foreign_key_type :binary_id

  schema "trainings" do
    field :end_date, :date
    field :start_date, :date

    belongs_to :user, User
    has_many :exercises, Exercise

    timestamps()
  end

  @doc """
  Monta o changeset de um treinamento a partir dos parâmetros recebidos.
  """
  def changeset(params) do
    %__MODULE__{}
    |> cast(params, @fields)
    |> validate_required(@fields)
    |> cast_assoc(:exercises)
  end
end
