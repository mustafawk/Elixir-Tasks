defmodule TasksWeb.GallerysLiveTest do
  use TasksWeb.ConnCase

  import Phoenix.LiveViewTest
  import Tasks.GalleryFixtures

  @create_attrs %{
    description: "some description",
    image: "some image",
    album_name: "some album_name",
    artist_name: "some artist_name"
  }
  @update_attrs %{
    description: "some updated description",
    image: "some updated image",
    album_name: "some updated album_name",
    artist_name: "some updated artist_name"
  }
  @invalid_attrs %{description: nil, image: nil, album_name: nil, artist_name: nil}
  defp create_gallerys(_) do
    gallerys = gallerys_fixture()

    %{gallerys: gallerys}
  end

  describe "Index" do
    setup [:create_gallerys]

    test "lists all gallerys", %{conn: conn, gallerys: gallerys} do
      {:ok, _index_live, html} = live(conn, ~p"/gallerys")

      assert html =~ "Listing Gallerys"
      assert html =~ gallerys.album_name
    end

    test "saves new gallerys", %{conn: conn} do
      {:ok, index_live, _html} = live(conn, ~p"/gallerys")

      assert {:ok, form_live, _} =
               index_live
               |> element("a", "New Gallerys")
               |> render_click()
               |> follow_redirect(conn, ~p"/gallerys/new")

      assert render(form_live) =~ "New Gallerys"

      assert form_live
             |> form("#gallerys-form", gallerys: @invalid_attrs)
             |> render_change() =~ "can&#39;t be blank"

      assert {:ok, index_live, _html} =
               form_live
               |> form("#gallerys-form", gallerys: @create_attrs)
               |> render_submit()
               |> follow_redirect(conn, ~p"/gallerys")

      html = render(index_live)
      assert html =~ "Gallerys created successfully"
      assert html =~ "some album_name"
    end

    test "updates gallerys in listing", %{conn: conn, gallerys: gallerys} do
      {:ok, index_live, _html} = live(conn, ~p"/gallerys")

      assert {:ok, form_live, _html} =
               index_live
               |> element("#gallerys-#{gallerys.id} a", "Edit")
               |> render_click()
               |> follow_redirect(conn, ~p"/gallerys/#{gallerys}/edit")

      assert render(form_live) =~ "Edit Gallerys"

      assert form_live
             |> form("#gallerys-form", gallerys: @invalid_attrs)
             |> render_change() =~ "can&#39;t be blank"

      assert {:ok, index_live, _html} =
               form_live
               |> form("#gallerys-form", gallerys: @update_attrs)
               |> render_submit()
               |> follow_redirect(conn, ~p"/gallerys")

      html = render(index_live)
      assert html =~ "Gallerys updated successfully"
      assert html =~ "some updated album_name"
    end

    test "deletes gallerys in listing", %{conn: conn, gallerys: gallerys} do
      {:ok, index_live, _html} = live(conn, ~p"/gallerys")

      assert index_live |> element("#gallerys-#{gallerys.id} a", "Delete") |> render_click()
      refute has_element?(index_live, "#gallerys-#{gallerys.id}")
    end
  end

  describe "Show" do
    setup [:create_gallerys]

    test "displays gallerys", %{conn: conn, gallerys: gallerys} do
      {:ok, _show_live, html} = live(conn, ~p"/gallerys/#{gallerys}")

      assert html =~ "Show Gallerys"
      assert html =~ gallerys.album_name
    end

    test "updates gallerys and returns to show", %{conn: conn, gallerys: gallerys} do
      {:ok, show_live, _html} = live(conn, ~p"/gallerys/#{gallerys}")

      assert {:ok, form_live, _} =
               show_live
               |> element("a", "Edit")
               |> render_click()
               |> follow_redirect(conn, ~p"/gallerys/#{gallerys}/edit?return_to=show")

      assert render(form_live) =~ "Edit Gallerys"

      assert form_live
             |> form("#gallerys-form", gallerys: @invalid_attrs)
             |> render_change() =~ "can&#39;t be blank"

      assert {:ok, show_live, _html} =
               form_live
               |> form("#gallerys-form", gallerys: @update_attrs)
               |> render_submit()
               |> follow_redirect(conn, ~p"/gallerys/#{gallerys}")

      html = render(show_live)
      assert html =~ "Gallerys updated successfully"
      assert html =~ "some updated album_name"
    end
  end
end
