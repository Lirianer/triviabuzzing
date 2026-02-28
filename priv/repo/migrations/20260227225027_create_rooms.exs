defmodule Triviabuzzing.Repo.Migrations.CreateRooms do
  use Ecto.Migration

  def change do
    create table(:rooms) do
      add :title, :string
      add :code, :string
      add :players, :integer

      timestamps(type: :utc_datetime)
    end

    create unique_index(:rooms, [:code])
  end
end
