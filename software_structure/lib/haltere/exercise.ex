defmodule Haltere.Exercise do
  @moduledoc """
  Esquema de exercício que compõe um treinamento.

  Campos:
    * `name`: nome do exercício;
    * `protocol_description`: protocolo de execução (séries, repetições);
    * `repetitions`: número de repetições;
    * `youtube_video_url`: vídeo de referência da execução.
  """

  use Ecto.Schema
  import Ecto.Changeset

  alias Haltere.Training

  @fields [:name, :protocol_description, :repetitions, :youtube_video_url]
  @primary_key {:id, :binary_id, autogenerate: true}
  @foreign_key_type :binary_id

  schema "exercises" do
    field :name, :string
    field :protocol_description, :string
    field :repetitions, :string
    field :youtube_video_url, :string

    belongs_to :training, Training

    timestamps()
  end

  @doc """
  Monta o changeset de um exercício a partir dos parâmetros recebidos.
  """
  def changeset(exercise, params) do
    exercise
    |> cast(params, @fields)
    |> validate_required(@fields)
  end
end
