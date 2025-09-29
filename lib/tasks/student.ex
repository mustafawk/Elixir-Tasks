defmodule Tasks.Student do
  @moduledoc """
  The Student context.
  """

  import Ecto.Query, warn: false
  alias Tasks.Repo

  alias Tasks.Student.Students

  @doc """
  Returns the list of students.

  ## Examples

      iex> list_students()
      [%Students{}, ...]

  """
  def list_students do
    Repo.all(Students)
  end

  def search_students(ss, opt) do
    search_for = "%#{ss}%"

    query =
      case opt do
        "nn" -> from p in Students, where: ilike(p.name, ^search_for)
        "rr" -> from p in Students, where: ilike(p.roll_number, ^search_for)
        "dd" -> from p in Students, where: ilike(p.department, ^search_for)
        _ -> from p in Students, where: ilike(p.name, ^search_for)
      end

    Repo.all(query)
  end

  @doc """
  Gets a single students.

  Raises `Ecto.NoResultsError` if the Students does not exist.

  ## Examples

      iex> get_students!(123)
      %Students{}

      iex> get_students!(456)
      ** (Ecto.NoResultsError)

  """
  def get_students!(id), do: Repo.get!(Students, id)

  @doc """
  Creates a students.

  ## Examples

      iex> create_students(%{field: value})
      {:ok, %Students{}}

      iex> create_students(%{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def create_students(attrs) do
    %Students{}
    |> Students.changeset(attrs)
    |> Repo.insert()
  end

  @doc """
  Updates a students.

  ## Examples

      iex> update_students(students, %{field: new_value})
      {:ok, %Students{}}

      iex> update_students(students, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def update_students(%Students{} = students, attrs) do
    students
    |> Students.changeset(attrs)
    |> Repo.update()
  end

  @doc """
  Deletes a students.

  ## Examples

      iex> delete_students(students)
      {:ok, %Students{}}

      iex> delete_students(students)
      {:error, %Ecto.Changeset{}}

  """
  def delete_students(%Students{} = students) do
    Repo.delete(students)
  end

  @doc """
  Returns an `%Ecto.Changeset{}` for tracking students changes.

  ## Examples

      iex> change_students(students)
      %Ecto.Changeset{data: %Students{}}

  """
  def change_students(%Students{} = students, attrs \\ %{}) do
    Students.changeset(students, attrs)
  end
end
