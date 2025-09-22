defmodule Tasks.Repo.Migrations.CreatePosts do
  use Ecto.Migration

  def change do
    create table(:posts) do
      add :name, :string
      add :desc, :text
      add :status, :integer

      timestamps(type: :utc_datetime)
    end
  end
end
