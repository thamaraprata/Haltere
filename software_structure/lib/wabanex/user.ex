defmodule Wabanex.User do
  @moduledoc """
  Esquema do aluno da academia.

  Campos:
    * `email`: identificador único do aluno (índice único na tabela `users`);
    * `name`: nome do aluno;
    * `password`: senha de acesso.

  A senha nunca é persistida em texto claro: o `changeset/1` a substitui pelo
  hash Argon2 antes de gravar.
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
    |> hash_password()
  end

  defp hash_password(changeset) do
    case fetch_change(changeset, :password) do
      {:ok, password} -> put_change(changeset, :password, Argon2.hash_pwd_salt(password))
      :error -> changeset
    end
  end
end
