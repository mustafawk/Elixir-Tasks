defmodule Tasks.Book.Books do
  use Ecto.Schema
  import Ecto.Changeset

  schema "books" do
    field :title, :string
    field :author, :string
    field :summary, :string

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(books, attrs) do
    books
    |> cast(attrs, [:title, :author, :summary])
    |> validate_required([:title, :author, :summary])
  end
end
