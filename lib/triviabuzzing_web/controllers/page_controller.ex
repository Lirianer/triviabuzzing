defmodule TriviabuzzingWeb.PageController do
  alias Triviabuzzing.Trivia.Player
  alias Triviabuzzing.Repo
  alias Triviabuzzing.Trivia.Room
  use TriviabuzzingWeb, :controller
  import Phoenix.Component, only: [to_form: 1]

  def home(conn, _params) do
    render(conn, :home, form: to_form(%{"name" => "", "code" => ""}))
  end

  def login(conn, %{"name" => name, "type" => type} = params) do
    code = Map.get(params, "code")

    with {:ok, player} <- create_player(name),
        {:ok, room}   <- get_or_create_room(type, player, code) do
      render(conn, :room, room: room)
    else
      {:error, %Ecto.Changeset{} = _changeset} ->
        conn
        |> put_flash(:error, "Invalid information. Please check the form.")
        |> render(:home, form: to_form(params))

      {:error, :room_not_found} ->
        conn
        |> put_flash(:error, "That room code doesn't exist.")
        |> render(:home, form: to_form(params))

      {:error, _reason} ->
        conn
        |> put_flash(:error, "Something went wrong. Try again.")
        |> render(:home, form: to_form(params))
    end
  end

  # --- Private Helpers for Cleanliness ---

  defp create_player(name) do
    %Player{}
    |> Player.changeset(%{name: name})
    |> Repo.insert()
  end

  defp get_or_create_room("new", player, _code) do
    %Room{
      title: "Sala de #{player.name}",
      code: Room.random_code(),
      players: 0
    }
    |> Repo.insert()
  end

  defp get_or_create_room("code", _player, code) do
    case Repo.get_by(Room, code: code) do
      nil -> {:error, :room_not_found}
      room -> {:ok, room}
    end
  end
end
