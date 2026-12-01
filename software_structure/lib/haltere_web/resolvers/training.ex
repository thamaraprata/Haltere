defmodule HaltereWeb.Resolvers.Training do
  @moduledoc """
  Resolver GraphQL das operações de treinamento.
  """

  alias Haltere.Trainings.Create

  def create(%{input: params}, _context), do: Create.call(params)
end
