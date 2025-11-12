# This file is responsible for configuring your application
# and its dependencies with the aid of the Config module.
#
# This configuration file is loaded before any dependency and
# is restricted to this project.

# General application configuration
import Config

config :sagali,
  ecto_repos: [Sagali.Repo],
  generators: [timestamp_type: :utc_datetime]

# Configures the endpoint
config :sagali, SagaliWeb.Endpoint,
  url: [host: "localhost"],
  adapter: Bandit.PhoenixAdapter,
  render_errors: [
    formats: [html: SagaliWeb.ErrorHTML, json: SagaliWeb.ErrorJSON],
    layout: false
  ],
  pubsub_server: Sagali.PubSub,
  live_view: [signing_salt: "4E7oRhgp"]

config :sagali, SagaliWeb.Wallets,
  esplora_url: "https://mempool.space/testnet/api"

config :sagali, :lnd_rest_url, "https://localhost:8080"
config :sagali, :lnd_macaroon, System.get_env("LND_MACAROON") || "0201036c6e6402..."

config :lnd_client, Sagali.LndClient,
  node_uri: "127.0.0.1:10009",
  cert_path: "/path/to/tls.cert",
  macaroon_path: "/path/to/admin.macaroon"


# Configures the mailer
#
# By default it uses the "Local" adapter which stores the emails
# locally. You can see the emails in your browser, at "/dev/mailbox".
#
# For production it's recommended to configure a different adapter
# at the `config/runtime.exs`.
config :sagali, Sagali.Mailer, adapter: Swoosh.Adapters.Local

# Configure esbuild (the version is required)
config :esbuild,
  version: "0.25.4",
  sagali: [
    args:
      ~w(js/app.js --bundle --target=es2022 --outdir=../priv/static/assets/js --external:/fonts/* --external:/images/* --alias:@=.),
    cd: Path.expand("../assets", __DIR__),
    env: %{"NODE_PATH" => [Path.expand("../deps", __DIR__), Mix.Project.build_path()]}
  ]

# Configure tailwind (the version is required)
config :tailwind,
  version: "4.1.7",
  sagali: [
    args: ~w(
      --input=assets/css/app.css
      --output=priv/static/assets/css/app.css
    ),
    cd: Path.expand("..", __DIR__)
  ]

# Configures Elixir's Logger
config :logger, :default_formatter,
  format: "$time $metadata[$level] $message\n",
  metadata: [:request_id]

# Use Jason for JSON parsing in Phoenix
config :phoenix, :json_library, Jason

# Import environment specific config. This must remain at the bottom
# of this file so it overrides the configuration defined above.
import_config "#{config_env()}.exs"
