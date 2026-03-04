defmodule TriviabuzzingWeb.HomeLive do
  alias Triviabuzzing.Repo
  alias Triviabuzzing.Trivia.Room
  alias Triviabuzzing.Trivia.Player
  use TriviabuzzingWeb, :live_view

  def mount(_params, _session, socket) do
    initial_form = to_form(%{"name" => "", "code" => ""})
    {:ok, assign(socket, form: initial_form)}
  end

  def handle_event("login", %{"name" => name, "code" => code, "type" => type} = params, socket) do
    case try_login(type, name, code) do
      {:ok, room} -> {:noreply, push_navigate(socket, to: ~p"/rooms/#{room.code}")}
      {:error, _reason} -> {:noreply,
        socket
        |> put_flash(:error, "Ocurrio un problema")
        |> assign(form: to_form(params))
      }
    end
  end

  def handle_event("validate", %{"name" => _name} = params, socket) do
    changeset =
      %Player{}
      |> Player.changeset(params)
      |> Map.put(:action, :validate)

    IO.inspect(changeset)

    {:noreply, socket |> assign(form: to_form(changeset))}
  end

  def try_login(type, name, code) do
    with {:ok, player} <- create_player(name),
        {:ok, room}   <- get_or_create_room(type, player, code) do
      {:ok, room}
    else
      {:error, reason} -> {:error, reason}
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
