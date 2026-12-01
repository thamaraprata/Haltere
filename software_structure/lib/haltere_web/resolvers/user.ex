defmodule HaltereWeb.Resolvers.User do
  @moduledoc """
  Resolver GraphQL das operações de usuário.
  """

  alias Haltere.Users.{Create, Get}

  def create(%{input: params}, _context), do: Create.call(params)
  def get(%{id: user_id}, _context), do: Get.call(user_id)
end
