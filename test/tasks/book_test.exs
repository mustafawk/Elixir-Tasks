defmodule Tasks.BookTest do
  use Tasks.DataCase

  alias Tasks.Book

  describe "books" do
    alias Tasks.Book.Books

    import Tasks.BookFixtures

    @invalid_attrs %{title: nil, author: nil, summary: nil}

    test "list_books/0 returns all books" do
      books = books_fixture()
      assert Book.list_books() == [books]
    end

    test "get_books!/1 returns the books with given id" do
      books = books_fixture()
      assert Book.get_books!(books.id) == books
    end

    test "create_books/1 with valid data creates a books" do
      valid_attrs = %{title: "some title", author: "some author", summary: "some summary"}

      assert {:ok, %Books{} = books} = Book.create_books(valid_attrs)
      assert books.title == "some title"
      assert books.author == "some author"
      assert books.summary == "some summary"
    end

    test "create_books/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Book.create_books(@invalid_attrs)
    end

    test "update_books/2 with valid data updates the books" do
      books = books_fixture()

      update_attrs = %{
        title: "some updated title",
        author: "some updated author",
        summary: "some updated summary"
      }

      assert {:ok, %Books{} = books} = Book.update_books(books, update_attrs)
      assert books.title == "some updated title"
      assert books.author == "some updated author"
      assert books.summary == "some updated summary"
    end

    test "update_books/2 with invalid data returns error changeset" do
      books = books_fixture()
      assert {:error, %Ecto.Changeset{}} = Book.update_books(books, @invalid_attrs)
      assert books == Book.get_books!(books.id)
    end

    test "delete_books/1 deletes the books" do
      books = books_fixture()
      assert {:ok, %Books{}} = Book.delete_books(books)
      assert_raise Ecto.NoResultsError, fn -> Book.get_books!(books.id) end
    end

    test "change_books/1 returns a books changeset" do
      books = books_fixture()
      assert %Ecto.Changeset{} = Book.change_books(books)
    end
  end
end
