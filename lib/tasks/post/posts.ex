defmodule Tasks.Post.Posts do
  use Ecto.Schema
  import Ecto.Changeset

  schema "posts" do
    field :name, :string
    field :desc, :string
    field :status, :integer

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(posts, attrs) do
    posts
    |> cast(attrs, [:name, :desc, :status])
    |> validate_required([:name, :desc, :status])
  end
end
