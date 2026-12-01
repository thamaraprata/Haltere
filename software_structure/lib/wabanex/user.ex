defmodule Wabanex.User do
  @moduledoc """
  Esquema do aluno da academia.

  Campos:
    * `email`: identificador único do aluno (índice único na tabela `users`);
    * `name`: nome do aluno;
    * `password`: senha de acesso.

  Observação: nesta versão a senha é persistida em texto claro. A refatoração
  de segurança substitui esse campo por um hash (Argon2).
  """

  use Ecto.Schema
  import Ecto.Changeset

  alias Wabanex.Training

  @fields [:email, :password, :name]
  @primary_key {:id, :binary_id, autogenerate: true}

  schema "users" do
    field :email, :string
    field :name, :string
    field :password, :string

    has_many :trainings, Training

    timestamps()
  end

  @doc """
  Monta o changeset de um usuário a partir dos parâmetros recebidos.

  Regras de validação:
    * `email`, `name` e `password` são obrigatórios;
    * `password` precisa ter ao menos 6 caracteres;
    * `name` precisa ter ao menos 2 caracteres;
    * `email` precisa conter "@";
    * `email` precisa ser único (índice único no banco).
  """
  def changeset(params) do
    %__MODULE__{}
    |> cast(params, @fields)
    |> validate_required(@fields)
    |> validate_length(:password, min: 6)
    |> validate_length(:name, min: 2)
    |> validate_format(:email, ~r/@/)
    |> unique_constraint([:email])
  end
end
