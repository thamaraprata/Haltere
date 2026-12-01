defmodule HaltereWeb.Schema do
  @moduledoc """
  Schema GraphQL da aplicação: ponto de entrada da API `/api/graphql`.
  """

  use Absinthe.Schema

  import_types(HaltereWeb.Schema.Types.Root)

  query do
    import_fields(:root_query)
  end

  mutation do
    import_fields(:root_mutation)
  end
end
