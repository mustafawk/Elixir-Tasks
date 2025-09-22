defmodule TasksWeb.PostsControllerTest do
  use TasksWeb.ConnCase

  import Tasks.PostFixtures

  @create_attrs %{name: "some name", status: 42, desc: "some desc"}
  @update_attrs %{name: "some updated name", status: 43, desc: "some updated desc"}
  @invalid_attrs %{name: nil, status: nil, desc: nil}

  describe "index" do
    test "lists all posts", %{conn: conn} do
      conn = get(conn, ~p"/posts")
      assert html_response(conn, 200) =~ "Listing Posts"
    end
  end

  describe "new posts" do
    test "renders form", %{conn: conn} do
      conn = get(conn, ~p"/posts/new")
      assert html_response(conn, 200) =~ "New Posts"
    end
  end

  describe "create posts" do
    test "redirects to show when data is valid", %{conn: conn} do
      conn = post(conn, ~p"/posts", posts: @create_attrs)

      assert %{id: id} = redirected_params(conn)
      assert redirected_to(conn) == ~p"/posts/#{id}"

      conn = get(conn, ~p"/posts/#{id}")
      assert html_response(conn, 200) =~ "Posts #{id}"
    end

    test "renders errors when data is invalid", %{conn: conn} do
      conn = post(conn, ~p"/posts", posts: @invalid_attrs)
      assert html_response(conn, 200) =~ "New Posts"
    end
  end

  describe "edit posts" do
    setup [:create_posts]

    test "renders form for editing chosen posts", %{conn: conn, posts: posts} do
      conn = get(conn, ~p"/posts/#{posts}/edit")
      assert html_response(conn, 200) =~ "Edit Posts"
    end
  end

  describe "update posts" do
    setup [:create_posts]

    test "redirects when data is valid", %{conn: conn, posts: posts} do
      conn = put(conn, ~p"/posts/#{posts}", posts: @update_attrs)
      assert redirected_to(conn) == ~p"/posts/#{posts}"

      conn = get(conn, ~p"/posts/#{posts}")
      assert html_response(conn, 200) =~ "some updated name"
    end

    test "renders errors when data is invalid", %{conn: conn, posts: posts} do
      conn = put(conn, ~p"/posts/#{posts}", posts: @invalid_attrs)
      assert html_response(conn, 200) =~ "Edit Posts"
    end
  end

  describe "delete posts" do
    setup [:create_posts]

    test "deletes chosen posts", %{conn: conn, posts: posts} do
      conn = delete(conn, ~p"/posts/#{posts}")
      assert redirected_to(conn) == ~p"/posts"

      assert_error_sent 404, fn ->
        get(conn, ~p"/posts/#{posts}")
      end
    end
  end

  defp create_posts(_) do
    posts = posts_fixture()

    %{posts: posts}
  end
end
