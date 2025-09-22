defmodule Tasks.PostFixtures do
  @moduledoc """
  This module defines test helpers for creating
  entities via the `Tasks.Post` context.
  """

  @doc """
  Generate a posts.
  """
  def posts_fixture(attrs \\ %{}) do
    {:ok, posts} =
      attrs
      |> Enum.into(%{
        desc: "some desc",
        name: "some name",
        status: 42
      })
      |> Tasks.Post.create_posts()

    posts
  end
end
