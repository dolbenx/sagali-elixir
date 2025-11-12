defmodule Sagali.Repo do
  use Ecto.Repo,
    otp_app: :sagali,
    adapter: Ecto.Adapters.Postgres
end
