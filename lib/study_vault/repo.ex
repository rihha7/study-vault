defmodule StudyVault.Repo do
  use Ecto.Repo,
    otp_app: :study_vault,
    adapter: Ecto.Adapters.Postgres
end
