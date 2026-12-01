[
  import_deps: [:ecto, :ecto_sql, :phoenix],
  subdirectories: ["priv/*/migrations"],
  inputs: [
    "{mix,.formatter}.exs",
    "config/{config,dev,prod,prod.secret,test}.exs",
    "{lib,test}/**/*.{ex,exs}"
  ]
]
