defmodule WebinarPlatform.Webinars do
  import Ecto.Query, warn: false
  alias WebinarPlatform.Repo
  alias WebinarPlatform.Webinars.{Room, Participant}

  def list_rooms do
    Repo.all(Room)
  end

  def get_room!(id) do
    Repo.get!(Room, id)
  end

  def create_room(attrs \\ %{}) do
    %Room{}
    |> Room.changeset(attrs)
    |> Repo.insert()
  end

  def update_room(%Room{} = room, attrs) do
    room
    |> Room.changeset(attrs)
    |> Repo.update()
  end

  def delete_room(%Room{} = room) do
    Repo.delete(room)
  end

  def list_active_rooms do
    Room
    |> where([r], r.status == "live")
    |> Repo.all()
  end

  def list_room_participants(room_id) do
    Participant
    |> where([p], p.room_id == ^room_id)
    |> Repo.all()
  end

  def join_room(room_id, user_id, attrs \\ %{}) do
    attrs =
      Map.merge(attrs, %{
        room_id: room_id,
        user_id: user_id,
        joined_at: DateTime.utc_now()
      })

    %Participant{}
    |> Participant.changeset(attrs)
    |> Repo.insert()
  end

  def update_participant_role(room_id, user_id, new_role) do
    participant = Repo.get_by(Participant, room_id: room_id, user_id: user_id)

    if participant do
      participant
      |> Participant.changeset(%{role: new_role})
      |> Repo.update()
    else
      {:error, :not_found}
    end
  end

  def get_room_with_participants!(id) do
    Room
    |> Repo.get!(id)
    |> Repo.preload(:participants)
  end
end
