defmodule Triviabuzzing.Application do
  # See https://hexdocs.pm/elixir/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      TriviabuzzingWeb.Telemetry,
      Triviabuzzing.Repo,
      {DNSCluster, query: Application.get_env(:triviabuzzing, :dns_cluster_query) || :ignore},
      {Phoenix.PubSub, name: Triviabuzzing.PubSub},
      # Start a worker by calling: Triviabuzzing.Worker.start_link(arg)
      # {Triviabuzzing.Worker, arg},
      # Start to serve requests, typically the last entry
      TriviabuzzingWeb.Endpoint
    ]

    # See https://hexdocs.pm/elixir/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: Triviabuzzing.Supervisor]
    Supervisor.start_link(children, opts)
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  def config_change(changed, _new, removed) do
    TriviabuzzingWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end
