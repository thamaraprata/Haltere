defmodule HaltereWeb.Schema.Types.Root do
  @moduledoc """
  Tipos raiz do schema GraphQL: consultas e mutações.

  * `root_query`: consulta de usuário por id;
  * `root_mutation`: criação de usuário e de treinamento.
  """

  use Absinthe.Schema.Notation

  alias Crudry.Middlewares.TranslateErrors
  alias HaltereWeb.Resolvers.{Training, User}
  alias HaltereWeb.Schema.Types

  import_types(Types.Custom.UUID4)
  import_types(Types.Training)
  import_types(Types.User)

  object :root_query do
    field :user, type: :user do
      arg(:id, non_null(:uuid4))

      resolve(&User.get/2)
    end
  end

  object :root_mutation do
    field :create_user, type: :user do
      arg(:input, non_null(:create_user_input))

      resolve(&User.create/2)
      middleware(TranslateErrors)
    end

    field :create_training, type: :training do
      arg(:input, non_null(:create_training_input))

      resolve(&Training.create/2)
      middleware(TranslateErrors)
    end
  end
end
