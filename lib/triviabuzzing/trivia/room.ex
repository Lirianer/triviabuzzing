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

  def random_code do
    alphabet =
      Enum.to_list(?A..?Z) ++
      Enum.to_list(?0..?9)

    Enum.map(1..6, fn _ ->
      Enum.random(alphabet)
    end)
    |> Enum.join("")
  end
end
