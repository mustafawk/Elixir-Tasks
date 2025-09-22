defmodule Tasks.Repo.Migrations.CreateGallerys do
  use Ecto.Migration

  def change do
    create table(:gallerys) do
      add :album_name, :string
      add :artist_name, :string
      add :description, :string
      add :image, :string

      timestamps(type: :utc_datetime)
    end
  end
end
