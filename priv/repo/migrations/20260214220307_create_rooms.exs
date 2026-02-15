defmodule WebinarPlatform.Repo.Migrations.CreateRooms do
  use Ecto.Migration

  def change do
    create table(:rooms) do
      add :title, :string, null: false
      add :description, :text
      add :host_id, :string, null: false
      add :status, :string, default: "scheduled"
      add :max_participants, :integer, default: 100
      add :started_at, :utc_datetime
      add :ended_at, :utc_datetime

      timestamps()
    end

    create index(:rooms, [:host_id])
    create index(:rooms, [:status])
  end
end
