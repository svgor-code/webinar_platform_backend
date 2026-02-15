defmodule WebinarPlatform.Webinars.Room do
  use Ecto.Schema
  import Ecto.Changeset

  schema "rooms" do
    field :title, :string
    field :description, :string
    field :host_id, :string
    field :status, :string, default: "scheduled"
    field :max_participants, :integer, default: 100
    field :started_at, :utc_datetime
    field :ended_at, :utc_datetime

    has_many :participants, WebinarPlatform.Webinars.Participant

    timestamps()
  end

  @doc false
  def changeset(room, attrs) do
    room
    |> cast(attrs, [
      :title,
      :description,
      :host_id,
      :status,
      :max_participants,
      :started_at,
      :ended_at
    ])
    |> validate_required([:title, :host_id])
    |> validate_inclusion(:status, ["scheduled", "live", "ended"])
    |> validate_number(:max_participants, greater_then: 0)
  end
end
