# ---------------------------------------------------------------------------
# Imagem de produção do Haltere.
# Build multi-stage: compila o release OTP no estágio builder e executa
# apenas o release no estágio runner.
# ---------------------------------------------------------------------------
ARG ELIXIR_VERSION=1.14.0
ARG OTP_VERSION=25.2
# As imagens do hexpm/elixir sao datadas: a tag antiga (20231009) saiu do
# registro e quebrava o build da imagem. O runner usa a imagem slim do bullseye.
ARG BUILDER_TAG=1.14.0-erlang-25.2-debian-bullseye-20260610-slim
ARG RUNNER_TAG=bullseye-slim

ARG BUILDER_IMAGE="hexpm/elixir:${BUILDER_TAG}"
ARG RUNNER_IMAGE="debian:${RUNNER_TAG}"

FROM ${BUILDER_IMAGE} AS builder

RUN sed -i 's|deb.debian.org/debian|archive.debian.org/debian|g' /etc/apt/sources.list \
  && sed -i 's|security.debian.org/debian-security|archive.debian.org/debian-security|g' /etc/apt/sources.list \
  && sed -i '/bullseye-updates/d' /etc/apt/sources.list \
  && apt-get -o Acquire::Check-Valid-Until=false update -y \
  && apt-get install -y build-essential git curl ca-certificates \
  && apt-get clean \
  && rm -rf /var/lib/apt/lists/*

WORKDIR /app

RUN mix local.hex --force && mix local.rebar --force

ENV MIX_ENV="prod"

# config/prod.secret.exs exige estas variaveis ja em tempo de compilacao.
# Os valores abaixo sao ficticios e servem apenas para compilar o release
# dentro da imagem; os valores reais sao injetados pelo Fly.io em tempo de
# execucao, com flyctl secrets set.
ENV DATABASE_URL=ecto://postgres:postgres@localhost/haltere_prod
ENV SECRET_KEY_BASE=valor_ficticio_de_compilacao_nao_usado_em_runtime_0123456789

# Dependências primeiro: camada reaproveitada enquanto o mix.lock não muda.
COPY mix.exs mix.lock ./
RUN mix deps.get --only $MIX_ENV

COPY config config
RUN mix deps.compile

COPY priv priv
COPY lib lib
COPY rel rel
RUN mix compile

COPY .formatter.exs .credo.exs ./
RUN mix release

# ---------------------------------------------------------------------------
FROM ${RUNNER_IMAGE} AS runner

RUN sed -i 's|deb.debian.org/debian|archive.debian.org/debian|g' /etc/apt/sources.list \
  && sed -i 's|security.debian.org/debian-security|archive.debian.org/debian-security|g' /etc/apt/sources.list \
  && sed -i '/bullseye-updates/d' /etc/apt/sources.list \
  && apt-get -o Acquire::Check-Valid-Until=false update -y \
  && apt-get install -y libstdc++6 openssl libncurses5 locales ca-certificates curl \
  && apt-get clean \
  && rm -rf /var/lib/apt/lists/*

RUN sed -i '/en_US.UTF-8/s/^# //g' /etc/locale.gen && locale-gen
ENV LANG=en_US.UTF-8 LANGUAGE=en_US:en LC_ALL=en_US.UTF-8

WORKDIR /app
RUN chown nobody /app

ENV MIX_ENV="prod"

COPY --from=builder --chown=nobody:root /app/_build/${MIX_ENV}/rel/haltere ./

USER nobody

EXPOSE 4000
CMD ["/app/bin/server"]