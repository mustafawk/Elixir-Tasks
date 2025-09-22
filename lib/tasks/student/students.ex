defmodule Tasks.Student.Students do
  use Ecto.Schema
  import Ecto.Changeset

  schema "students" do
    field :name, :string
    field :roll_number, :string
    field :department, :string

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(students, attrs) do
    students
    |> cast(attrs, [:name, :roll_number, :department])
    |> validate_required([:name, :roll_number, :department])
  end
end
