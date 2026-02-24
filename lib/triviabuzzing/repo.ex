defmodule Triviabuzzing.Repo do
  use Ecto.Repo,
    otp_app: :triviabuzzing,
    adapter: Ecto.Adapters.Postgres
end
