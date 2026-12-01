use Mix.Config

# Configure your database
#
# The MIX_TEST_PARTITION environment variable can be used
# to provide built-in test partitioning in CI environment.
# Run `mix help test` for more information.
config :haltere, Haltere.Repo,
  username: "postgres",
  password: "postgres",
  database: "haltere_test#{System.get_env("MIX_TEST_PARTITION")}",
  hostname: "localhost",
  pool: Ecto.Adapters.SQL.Sandbox

# We don't run a server during test. If one is required,
# you can enable the server option below.
config :haltere, HaltereWeb.Endpoint,
  secret_key_base: "chave_de_teste_nao_usar_em_producao_000000000000000000000000",
  http: [port: 4002],
  server: false

# Print only warnings and errors during test
config :logger, level: :warn
