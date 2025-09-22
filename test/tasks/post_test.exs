defmodule Tasks.PostTest do
  use Tasks.DataCase

  alias Tasks.Post

  describe "posts" do
    alias Tasks.Post.Posts

    import Tasks.PostFixtures

    @invalid_attrs %{name: nil, status: nil, desc: nil}

    test "list_posts/0 returns all posts" do
      posts = posts_fixture()
      assert Post.list_posts() == [posts]
    end

    test "get_posts!/1 returns the posts with given id" do
      posts = posts_fixture()
      assert Post.get_posts!(posts.id) == posts
    end

    test "create_posts/1 with valid data creates a posts" do
      valid_attrs = %{name: "some name", status: 42, desc: "some desc"}

      assert {:ok, %Posts{} = posts} = Post.create_posts(valid_attrs)
      assert posts.name == "some name"
      assert posts.status == 42
      assert posts.desc == "some desc"
    end

    test "create_posts/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Post.create_posts(@invalid_attrs)
    end

    test "update_posts/2 with valid data updates the posts" do
      posts = posts_fixture()
      update_attrs = %{name: "some updated name", status: 43, desc: "some updated desc"}

      assert {:ok, %Posts{} = posts} = Post.update_posts(posts, update_attrs)
      assert posts.name == "some updated name"
      assert posts.status == 43
      assert posts.desc == "some updated desc"
    end

    test "update_posts/2 with invalid data returns error changeset" do
      posts = posts_fixture()
      assert {:error, %Ecto.Changeset{}} = Post.update_posts(posts, @invalid_attrs)
      assert posts == Post.get_posts!(posts.id)
    end

    test "delete_posts/1 deletes the posts" do
      posts = posts_fixture()
      assert {:ok, %Posts{}} = Post.delete_posts(posts)
      assert_raise Ecto.NoResultsError, fn -> Post.get_posts!(posts.id) end
    end

    test "change_posts/1 returns a posts changeset" do
      posts = posts_fixture()
      assert %Ecto.Changeset{} = Post.change_posts(posts)
    end
  end
end
