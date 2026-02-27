defmodule Triviabuzzing.Trivia.Room do
  use Ecto.Schema
  import Ecto.Changeset

  schema "rooms" do
    field :title, :string
    field :code, :string
    field :players, :integer

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(room, attrs) do
    room
    |> cast(attrs, [:title, :code, :players])
    |> validate_required([:title, :code, :players])
  end
end
