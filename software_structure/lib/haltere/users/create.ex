defmodule Haltere.Users.Create do
  @moduledoc """
  Caso de uso de criação de usuário.

  Valida os parâmetros com `Haltere.User.changeset/1` (que stores a senha
  como hash Argon2) e persiste o aluno.
  """
  alias Haltere.{Repo, User}

  def call(params) do
    params
    |> User.changeset()
    |> Repo.insert()
  end
end
