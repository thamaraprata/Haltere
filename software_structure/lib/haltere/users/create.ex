defmodule Haltere.Users.Create do
  alias Haltere.{Repo, User}

  def call(params) do
    params
    |> User.changeset()
    |> Repo.insert()
  end
end
