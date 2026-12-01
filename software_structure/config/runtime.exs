import Config

ambiente =
  if function_exported?(Config, :config_env, 0) do
    config_env()
  else
    nil
  end

producao =
  Enum.any?([
    ambiente == :prod,
    System.get_env("MIX_ENV") == "prod",
    not is_nil(System.get_env("RELEASE_NAME"))
  ])

database_url = System.get_env("DATABASE_URL")
secret_key_base = System.get_env("SECRET_KEY_BASE")

if producao and is_nil(database_url) do
  raise """
  environment variable DATABASE_URL is missing.
  For example: ecto://USER:PASS@HOST/DATABASE
  """
end

if producao and is_nil(secret_key_base) do
  raise """
  environment variable SECRET_KEY_BASE is missing.
  You can generate one by calling: mix phx.gen.secret
  """
end

if database_url do
  pool_size = String.to_integer(System.get_env("POOL_SIZE") || "10")

  config :haltere, Haltere.Repo,
    url: database_url,
    pool_size: pool_size
end

if secret_key_base do
  config :haltere, HaltereWeb.Endpoint, secret_key_base: secret_key_base
end

port =
  case System.get_env("PORT") do
    nil ->
      if producao do
        "4000"
      else
        nil
      end

    valor ->
      valor
  end

if port do
  config :haltere, HaltereWeb.Endpoint, http: [port: String.to_integer(port)]
end