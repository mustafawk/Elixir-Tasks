defmodule Tasks.StudentTest do
  use Tasks.DataCase

  alias Tasks.Student

  describe "students" do
    alias Tasks.Student.Students

    import Tasks.StudentFixtures

    @invalid_attrs %{name: nil, roll_number: nil, department: nil}

    test "list_students/0 returns all students" do
      students = students_fixture()
      assert Student.list_students() == [students]
    end

    test "get_students!/1 returns the students with given id" do
      students = students_fixture()
      assert Student.get_students!(students.id) == students
    end

    test "create_students/1 with valid data creates a students" do
      valid_attrs = %{
        name: "some name",
        roll_number: "some roll_number",
        department: "some department"
      }

      assert {:ok, %Students{} = students} = Student.create_students(valid_attrs)
      assert students.name == "some name"
      assert students.roll_number == "some roll_number"
      assert students.department == "some department"
    end

    test "create_students/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Student.create_students(@invalid_attrs)
    end

    test "update_students/2 with valid data updates the students" do
      students = students_fixture()

      update_attrs = %{
        name: "some updated name",
        roll_number: "some updated roll_number",
        department: "some updated department"
      }

      assert {:ok, %Students{} = students} = Student.update_students(students, update_attrs)
      assert students.name == "some updated name"
      assert students.roll_number == "some updated roll_number"
      assert students.department == "some updated department"
    end

    test "update_students/2 with invalid data returns error changeset" do
      students = students_fixture()
      assert {:error, %Ecto.Changeset{}} = Student.update_students(students, @invalid_attrs)
      assert students == Student.get_students!(students.id)
    end

    test "delete_students/1 deletes the students" do
      students = students_fixture()
      assert {:ok, %Students{}} = Student.delete_students(students)
      assert_raise Ecto.NoResultsError, fn -> Student.get_students!(students.id) end
    end

    test "change_students/1 returns a students changeset" do
      students = students_fixture()
      assert %Ecto.Changeset{} = Student.change_students(students)
    end
  end
end
