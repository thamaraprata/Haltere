# This file is responsible for configuring your application
# and its dependencies with the aid of the Mix.Config module.
#
# This configuration file is loaded before any dependency and
# is restricted to this project.

# General application configuration
use Mix.Config

config :haltere,
  ecto_repos: [Haltere.Repo]

# Diretório de dados do cálculo de IMC. O endpoint só aceita o NOME de um
# arquivo dentro deste diretório (nunca um caminho), o que elimina a
# leitura arbitrária de arquivos do servidor.
config :haltere, :imc_data_dir, "priv/imc_data"

config :haltere, Haltere.Repo,
  migration_primary_key: [type: :binary_id],
  migration_foreign_key: [type: :binary_id]


# Configures the endpoint
config :haltere, HaltereWeb.Endpoint,
  url: [host: "localhost"],
  render_errors: [view: HaltereWeb.ErrorView, accepts: ~w(json), layout: false],
  pubsub_server: Haltere.PubSub,
  live_view: [signing_salt: "RL8fTAPX"]

# Configures Elixir's Logger
config :logger, :console,
  format: "$time $metadata[$level] $message\n",
  metadata: [:request_id]

# Use Jason for JSON parsing in Phoenix
config :phoenix, :json_library, Jason

# Import environment specific config. This must remain at the bottom
# of this file so it overrides the configuration defined above.
import_config "#{Mix.env()}.exs"