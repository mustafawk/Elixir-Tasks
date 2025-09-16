defmodule Tasks.BookFixtures do
  @moduledoc """
  This module defines test helpers for creating
  entities via the `Tasks.Book` context.
  """

  @doc """
  Generate a books.
  """
  def books_fixture(attrs \\ %{}) do
    {:ok, books} =
      attrs
      |> Enum.into(%{
        author: "some author",
        summary: "some summary",
        title: "some title"
      })
      |> Tasks.Book.create_books()

    books
  end
end
