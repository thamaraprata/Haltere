defmodule HaltereWeb.Schema.Types.User do
  @moduledoc """
  Tipos GraphQL do usuário: o tipo de saída `User` e o tipo de entrada
  `CreateUserInput`.
  """
  use Absinthe.Schema.Notation

  @desc "Logic User Represetation"
  object :user do
    field :id, non_null(:uuid4)
    field :name, non_null(:string)
    field :email, non_null(:string)
    field :trainings, list_of(:training)
  end

  input_object :create_user_input do
    field :name, non_null(:string), description: "Users name"
    field :email, non_null(:string), description: "Users email"
    field :password, non_null(:string), description: "Users password"
  end
end
