defmodule Haltere.Repo do
  use Ecto.Repo,
    otp_app: :haltere,
    adapter: Ecto.Adapters.Postgres
end
