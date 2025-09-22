defmodule Tasks.Gallery.Gallerys do
  use Ecto.Schema
  import Ecto.Changeset

  schema "gallerys" do
    field :album_name, :string
    field :artist_name, :string
    field :description, :string
    field :image, :string

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(gallerys, attrs) do
    gallerys
    |> cast(attrs, [:album_name, :artist_name, :description, :image])
    |> validate_required([:album_name, :artist_name, :description, :image])
  end
end
