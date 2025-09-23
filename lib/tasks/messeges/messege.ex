defmodule Tasks.Messeges.Messege do
  use Ecto.Schema
  import Ecto.Changeset

  schema "messeges" do
    field :content, :string
    belongs_to :user, Tasks.Accounts.User
    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(messege, attrs) do
    messege
    |> cast(attrs, [:content, :user_id])
    |> validate_required([:content, :user_id])
   end
end
