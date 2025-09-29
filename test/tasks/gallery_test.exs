defmodule Tasks.GalleryTest do
  use Tasks.DataCase

  alias Tasks.Gallery

  describe "gallery" do
    alias Tasks.Gallery.Gallerys

    import Tasks.GalleryFixtures

    @invalid_attrs %{"": nil, description: nil, image: nil, album_name: nil, artist_name: nil}

    test "list_gallery/0 returns all gallery" do
      gallerys = gallerys_fixture()
      assert Gallery.list_gallery() == [gallerys]
    end

    test "get_gallerys!/1 returns the gallerys with given id" do
      gallerys = gallerys_fixture()
      assert Gallery.get_gallerys!(gallerys.id) == gallerys
    end

    test "create_gallerys/1 with valid data creates a gallerys" do
      valid_attrs = %{
        "": "some ",
        description: "some description",
        image: "some image",
        album_name: "some album_name",
        artist_name: "some artist_name"
      }

      assert {:ok, %Gallerys{} = gallerys} = Gallery.create_gallerys(valid_attrs)
      assert gallerys.==("some ")
      assert gallerys.description == "some description"
      assert gallerys.image == "some image"
      assert gallerys.album_name == "some album_name"
      assert gallerys.artist_name == "some artist_name"
    end

    test "create_gallerys/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Gallery.create_gallerys(@invalid_attrs)
    end

    test "update_gallerys/2 with valid data updates the gallerys" do
      gallerys = gallerys_fixture()

      update_attrs = %{
        "": "some updated ",
        description: "some updated description",
        image: "some updated image",
        album_name: "some updated album_name",
        artist_name: "some updated artist_name"
      }

      assert {:ok, %Gallerys{} = gallerys} = Gallery.update_gallerys(gallerys, update_attrs)
      assert gallerys.==("some updated ")
      assert gallerys.description == "some updated description"
      assert gallerys.image == "some updated image"
      assert gallerys.album_name == "some updated album_name"
      assert gallerys.artist_name == "some updated artist_name"
    end

    test "update_gallerys/2 with invalid data returns error changeset" do
      gallerys = gallerys_fixture()
      assert {:error, %Ecto.Changeset{}} = Gallery.update_gallerys(gallerys, @invalid_attrs)
      assert gallerys == Gallery.get_gallerys!(gallerys.id)
    end

    test "delete_gallerys/1 deletes the gallerys" do
      gallerys = gallerys_fixture()
      assert {:ok, %Gallerys{}} = Gallery.delete_gallerys(gallerys)
      assert_raise Ecto.NoResultsError, fn -> Gallery.get_gallerys!(gallerys.id) end
    end

    test "change_gallerys/1 returns a gallerys changeset" do
      gallerys = gallerys_fixture()
      assert %Ecto.Changeset{} = Gallery.change_gallerys(gallerys)
    end
  end

  describe "gallerys" do
    alias Tasks.Gallery.Gallerys

    import Tasks.GalleryFixtures

    @invalid_attrs %{string: nil, description: nil, image: nil, album_name: nil, artist_name: nil}

    test "list_gallerys/0 returns all gallerys" do
      gallerys = gallerys_fixture()
      assert Gallery.list_gallerys() == [gallerys]
    end

    test "get_gallerys!/1 returns the gallerys with given id" do
      gallerys = gallerys_fixture()
      assert Gallery.get_gallerys!(gallerys.id) == gallerys
    end

    test "create_gallerys/1 with valid data creates a gallerys" do
      valid_attrs = %{
        string: "some string",
        description: "some description",
        image: "some image",
        album_name: "some album_name",
        artist_name: "some artist_name"
      }

      assert {:ok, %Gallerys{} = gallerys} = Gallery.create_gallerys(valid_attrs)
      assert gallerys.string == "some string"
      assert gallerys.description == "some description"
      assert gallerys.image == "some image"
      assert gallerys.album_name == "some album_name"
      assert gallerys.artist_name == "some artist_name"
    end

    test "create_gallerys/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Gallery.create_gallerys(@invalid_attrs)
    end

    test "update_gallerys/2 with valid data updates the gallerys" do
      gallerys = gallerys_fixture()

      update_attrs = %{
        string: "some updated string",
        description: "some updated description",
        image: "some updated image",
        album_name: "some updated album_name",
        artist_name: "some updated artist_name"
      }

      assert {:ok, %Gallerys{} = gallerys} = Gallery.update_gallerys(gallerys, update_attrs)
      assert gallerys.string == "some updated string"
      assert gallerys.description == "some updated description"
      assert gallerys.image == "some updated image"
      assert gallerys.album_name == "some updated album_name"
      assert gallerys.artist_name == "some updated artist_name"
    end

    test "update_gallerys/2 with invalid data returns error changeset" do
      gallerys = gallerys_fixture()
      assert {:error, %Ecto.Changeset{}} = Gallery.update_gallerys(gallerys, @invalid_attrs)
      assert gallerys == Gallery.get_gallerys!(gallerys.id)
    end

    test "delete_gallerys/1 deletes the gallerys" do
      gallerys = gallerys_fixture()
      assert {:ok, %Gallerys{}} = Gallery.delete_gallerys(gallerys)
      assert_raise Ecto.NoResultsError, fn -> Gallery.get_gallerys!(gallerys.id) end
    end

    test "change_gallerys/1 returns a gallerys changeset" do
      gallerys = gallerys_fixture()
      assert %Ecto.Changeset{} = Gallery.change_gallerys(gallerys)
    end
  end

  describe "gallerys" do
    alias Tasks.Gallery.Gallerys

    import Tasks.GalleryFixtures

    @invalid_attrs %{description: nil, image: nil, album_name: nil, artist_name: nil}

    test "list_gallerys/0 returns all gallerys" do
      gallerys = gallerys_fixture()
      assert Gallery.list_gallerys() == [gallerys]
    end

    test "get_gallerys!/1 returns the gallerys with given id" do
      gallerys = gallerys_fixture()
      assert Gallery.get_gallerys!(gallerys.id) == gallerys
    end

    test "create_gallerys/1 with valid data creates a gallerys" do
      valid_attrs = %{
        description: "some description",
        image: "some image",
        album_name: "some album_name",
        artist_name: "some artist_name"
      }

      assert {:ok, %Gallerys{} = gallerys} = Gallery.create_gallerys(valid_attrs)
      assert gallerys.description == "some description"
      assert gallerys.image == "some image"
      assert gallerys.album_name == "some album_name"
      assert gallerys.artist_name == "some artist_name"
    end

    test "create_gallerys/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Gallery.create_gallerys(@invalid_attrs)
    end

    test "update_gallerys/2 with valid data updates the gallerys" do
      gallerys = gallerys_fixture()

      update_attrs = %{
        description: "some updated description",
        image: "some updated image",
        album_name: "some updated album_name",
        artist_name: "some updated artist_name"
      }

      assert {:ok, %Gallerys{} = gallerys} = Gallery.update_gallerys(gallerys, update_attrs)
      assert gallerys.description == "some updated description"
      assert gallerys.image == "some updated image"
      assert gallerys.album_name == "some updated album_name"
      assert gallerys.artist_name == "some updated artist_name"
    end

    test "update_gallerys/2 with invalid data returns error changeset" do
      gallerys = gallerys_fixture()
      assert {:error, %Ecto.Changeset{}} = Gallery.update_gallerys(gallerys, @invalid_attrs)
      assert gallerys == Gallery.get_gallerys!(gallerys.id)
    end

    test "delete_gallerys/1 deletes the gallerys" do
      gallerys = gallerys_fixture()
      assert {:ok, %Gallerys{}} = Gallery.delete_gallerys(gallerys)
      assert_raise Ecto.NoResultsError, fn -> Gallery.get_gallerys!(gallerys.id) end
    end

    test "change_gallerys/1 returns a gallerys changeset" do
      gallerys = gallerys_fixture()
      assert %Ecto.Changeset{} = Gallery.change_gallerys(gallerys)
    end
  end
end
