# ---------------------------------------------------------------------------
# Configuração de tempo de execução (avaliada quando a aplicação sobe).
#
# Sem este arquivo, config/prod.secret.exs é avaliado apenas na compilação e os
# valores de DATABASE_URL e SECRET_KEY_BASE ficam gravados na imagem: cada
# ambiente exigiria uma imagem própria. Com ele, a mesma imagem sobe em
# qualquer ambiente, lendo os secrets configurados no provedor
# (no Fly.io, via "flyctl secrets set").
#
# ATENÇÃO: este arquivo é avaliado em TODOS os ambientes, e não apenas em
# produção — inclusive em "mix compile", "mix ecto.create", "mix ecto.migrate"
# e "mix test". Exigir as variáveis sempre faria o projeto falhar no
# desenvolvimento e no job de testes da pipeline, em que o banco é um
# contêiner de serviço com credenciais fixas em config/test.exs.
#
# Por isso a obrigatoriedade vale apenas para o release de produção. Nos demais
# ambientes as variáveis são opcionais: quando existem, sobrescrevem a
# configuração; quando não existem, vale a de config/dev.exs ou config/test.exs.
# ---------------------------------------------------------------------------
import Config

ambiente =
  try do
    config_env()
  rescue
    _ -> nil
  end

producao =
  ambiente == :prod or
    System.get_env("MIX_ENV") == "prod" or
    not is_nil(System.get_env("RELEASE_NAME"))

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

# Fora de produção, quando a variável não existe, vale a configuração de
# config/dev.exs ou config/test.exs.

if database_url do
  config :haltere, Haltere.Repo,
    url: database_url,
    pool_size: String.to_integer(System.get_env("POOL_SIZE") || "10")
end

if secret_key_base do
  config :haltere, HaltereWeb.Endpoint, secret_key_base: secret_key_base
end

port =
  case System.get_env("PORT") do
    nil -> if producao, do: "4000", else: nil
    valor -> valor
  end

if port do
  config :haltere, HaltereWeb.Endpoint, http: [port: String.to_integer(port)]
end
