defmodule TasksWeb.BooksLiveTest do
  use TasksWeb.ConnCase

  import Phoenix.LiveViewTest
  import Tasks.BookFixtures

  @create_attrs %{title: "some title", author: "some author", summary: "some summary"}
  @update_attrs %{
    title: "some updated title",
    author: "some updated author",
    summary: "some updated summary"
  }
  @invalid_attrs %{title: nil, author: nil, summary: nil}
  defp create_books(_) do
    books = books_fixture()

    %{books: books}
  end

  describe "Index" do
    setup [:create_books]

    test "lists all books", %{conn: conn, books: books} do
      {:ok, _index_live, html} = live(conn, ~p"/books")

      assert html =~ "Listing Books"
      assert html =~ books.title
    end

    test "saves new books", %{conn: conn} do
      {:ok, index_live, _html} = live(conn, ~p"/books")

      assert {:ok, form_live, _} =
               index_live
               |> element("a", "New Books")
               |> render_click()
               |> follow_redirect(conn, ~p"/books/new")

      assert render(form_live) =~ "New Books"

      assert form_live
             |> form("#books-form", books: @invalid_attrs)
             |> render_change() =~ "can&#39;t be blank"

      assert {:ok, index_live, _html} =
               form_live
               |> form("#books-form", books: @create_attrs)
               |> render_submit()
               |> follow_redirect(conn, ~p"/books")

      html = render(index_live)
      assert html =~ "Books created successfully"
      assert html =~ "some title"
    end

    test "updates books in listing", %{conn: conn, books: books} do
      {:ok, index_live, _html} = live(conn, ~p"/books")

      assert {:ok, form_live, _html} =
               index_live
               |> element("#books-#{books.id} a", "Edit")
               |> render_click()
               |> follow_redirect(conn, ~p"/books/#{books}/edit")

      assert render(form_live) =~ "Edit Books"

      assert form_live
             |> form("#books-form", books: @invalid_attrs)
             |> render_change() =~ "can&#39;t be blank"

      assert {:ok, index_live, _html} =
               form_live
               |> form("#books-form", books: @update_attrs)
               |> render_submit()
               |> follow_redirect(conn, ~p"/books")

      html = render(index_live)
      assert html =~ "Books updated successfully"
      assert html =~ "some updated title"
    end

    test "deletes books in listing", %{conn: conn, books: books} do
      {:ok, index_live, _html} = live(conn, ~p"/books")

      assert index_live |> element("#books-#{books.id} a", "Delete") |> render_click()
      refute has_element?(index_live, "#books-#{books.id}")
    end
  end

  describe "Show" do
    setup [:create_books]

    test "displays books", %{conn: conn, books: books} do
      {:ok, _show_live, html} = live(conn, ~p"/books/#{books}")

      assert html =~ "Show Books"
      assert html =~ books.title
    end

    test "updates books and returns to show", %{conn: conn, books: books} do
      {:ok, show_live, _html} = live(conn, ~p"/books/#{books}")

      assert {:ok, form_live, _} =
               show_live
               |> element("a", "Edit")
               |> render_click()
               |> follow_redirect(conn, ~p"/books/#{books}/edit?return_to=show")

      assert render(form_live) =~ "Edit Books"

      assert form_live
             |> form("#books-form", books: @invalid_attrs)
             |> render_change() =~ "can&#39;t be blank"

      assert {:ok, show_live, _html} =
               form_live
               |> form("#books-form", books: @update_attrs)
               |> render_submit()
               |> follow_redirect(conn, ~p"/books/#{books}")

      html = render(show_live)
      assert html =~ "Books updated successfully"
      assert html =~ "some updated title"
    end
  end
end
