# ---------------------------------------------------------------------------
# Configuração de tempo de execução (avaliada quando o release sobe).
#
# Sem este arquivo, config/prod.secret.exs é avaliado apenas na compilação e os
# valores de DATABASE_URL e SECRET_KEY_BASE ficam gravados na imagem: cada
# ambiente exigiria uma imagem própria. Com ele, a mesma imagem sobe em
# qualquer ambiente, lendo os secrets configurados no provedor
# (no Fly.io, via "flyctl secrets set").
#
# As variáveis abaixo são obrigatórias em produção; a ausência delas faz o
# release recusar a inicialização, com mensagem explícita.
# ---------------------------------------------------------------------------
import Config

database_url =
  System.get_env("DATABASE_URL") ||
    raise """
    environment variable DATABASE_URL is missing.
    For example: ecto://USER:PASS@HOST/DATABASE
    """

secret_key_base =
  System.get_env("SECRET_KEY_BASE") ||
    raise """
    environment variable SECRET_KEY_BASE is missing.
    You can generate one by calling: mix phx.gen.secret
    """

config :haltere, Haltere.Repo,
  url: database_url,
  pool_size: String.to_integer(System.get_env("POOL_SIZE") || "10")

config :haltere, HaltereWeb.Endpoint,
  http: [
    port: String.to_integer(System.get_env("PORT") || "4000")
  ],
  secret_key_base: secret_key_base
