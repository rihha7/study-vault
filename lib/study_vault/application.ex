defmodule StudyVault.Application do
  # See https://elixir.hexdocs.pm/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      StudyVaultWeb.Telemetry,
      StudyVault.Repo,
      {DNSCluster, query: Application.get_env(:study_vault, :dns_cluster_query) || :ignore},
      {Phoenix.PubSub, name: StudyVault.PubSub},
      # Start a worker by calling: StudyVault.Worker.start_link(arg)
      # {StudyVault.Worker, arg},
      # Start to serve requests, typically the last entry
      StudyVaultWeb.Endpoint
    ]

    # See https://elixir.hexdocs.pm/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: StudyVault.Supervisor]
    Supervisor.start_link(children, opts)
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  def config_change(changed, _new, removed) do
    StudyVaultWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end
