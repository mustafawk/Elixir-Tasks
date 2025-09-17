defmodule Tasks.StudentFixtures do
  @moduledoc """
  This module defines test helpers for creating
  entities via the `Tasks.Student` context.
  """

  @doc """
  Generate a students.
  """
  def students_fixture(attrs \\ %{}) do
    {:ok, students} =
      attrs
      |> Enum.into(%{
        department: "some department",
        name: "some name",
        roll_number: "some roll_number"
      })
      |> Tasks.Student.create_students()

    students
  end
end
