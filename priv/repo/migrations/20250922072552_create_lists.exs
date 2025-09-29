defmodule Tasks.Repo.Migrations.CreateLists do
  use Ecto.Migration

  def change do
    create table(:lists) do
      add :name, :string
      add :desc, :string
      add :status, :integer

      timestamps(type: :utc_datetime)
    end
  end
end
