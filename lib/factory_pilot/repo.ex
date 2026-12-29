defmodule FactoryPilot.Repo do
  use Ecto.Repo,
    otp_app: :factory_pilot,
    adapter: Ecto.Adapters.Postgres
end
