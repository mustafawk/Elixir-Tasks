defmodule Tasks.GalleryFixtures do
  @moduledoc """
  This module defines test helpers for creating
  entities via the `Tasks.Gallery` context.
  """

  @doc """
  Generate a gallerys.
  """
  def gallerys_fixture(attrs \\ %{}) do
    {:ok, gallerys} =
      attrs
      |> Enum.into(%{
        : "some ",
        : "some ",
        : "some ",
        : "some ",
        album_name: "some album_name",
        artist_name: "some artist_name",
        description: "some description",
        image: "some image"
      })
      |> Tasks.Gallery.create_gallerys()

    gallerys
  end

  @doc """
  Generate a gallerys.
  """
  def gallerys_fixture(attrs \\ %{}) do
    {:ok, gallerys} =
      attrs
      |> Enum.into(%{
        album_name: "some album_name",
        artist_name: "some artist_name",
        description: "some description",
        image: "some image",
        string: "some string",
        string: "some string",
        string: "some string",
        string: "some string"
      })
      |> Tasks.Gallery.create_gallerys()

    gallerys
  end

  @doc """
  Generate a gallerys.
  """
  def gallerys_fixture(attrs \\ %{}) do
    {:ok, gallerys} =
      attrs
      |> Enum.into(%{
        album_name: "some album_name",
        artist_name: "some artist_name",
        description: "some description",
        image: "some image"
      })
      |> Tasks.Gallery.create_gallerys()

    gallerys
  end
end
