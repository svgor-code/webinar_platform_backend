defmodule WebinarPlatform.Repo do
  use Ecto.Repo,
    otp_app: :webinar_platform,
    adapter: Ecto.Adapters.Postgres
end
