defmodule Tasks.Repo.Migrations.CreateBooks do
  use Ecto.Migration

  def change do
    create table(:books) do
      add :title, :string
      add :author, :string
      add :summary, :text

      timestamps(type: :utc_datetime)
    end
  end
end
