defmodule WebinarPlatform.Repo.Migrations.CreateParticipants do
  use Ecto.Migration

  def change do
    create table(:participants) do
      add :room_id, references(:rooms, on_delete: :delete_all), null: false
      add :user_id, :string, null: false
      add :display_name, :string
      add :role, :string, default: "viewer"
      add :joined_at, :utc_datetime

      timestamps()
    end

    create index(:participants, [:room_id])
    create index(:participants, [:user_id])
    create unique_index(:participants, [:room_id, :user_id])
  end
end
