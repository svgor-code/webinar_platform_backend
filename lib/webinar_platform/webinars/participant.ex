defmodule WebinarPlatform.Webinars.Participant do
  use Ecto.Schema
  import Ecto.Changeset

  schema "participants" do
    field :user_id, :string
    field :display_name, :string
    field :role, :string, default: "viewer"

    belongs_to :room, WebinarPlatform.Webinars.Room

    timestamps()
  end

  @doc false
  def changeset(participant, attrs) do
    participant
    |> cast(attrs, [:user_id, :display_name, :role, :joined_at])
    |> validate_required([:user_id, :room_id])
    |> validate_inclusion(:role, ["viewer", "moderator", "speaker"])
    |> unique_constraint([:room_id, :user_id])
  end
end
