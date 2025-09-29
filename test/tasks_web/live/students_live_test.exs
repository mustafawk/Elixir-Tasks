defmodule TasksWeb.StudentsLiveTest do
  use TasksWeb.ConnCase

  import Phoenix.LiveViewTest
  import Tasks.StudentFixtures

  @create_attrs %{
    name: "some name",
    roll_number: "some roll_number",
    department: "some department"
  }
  @update_attrs %{
    name: "some updated name",
    roll_number: "some updated roll_number",
    department: "some updated department"
  }
  @invalid_attrs %{name: nil, roll_number: nil, department: nil}
  defp create_students(_) do
    students = students_fixture()

    %{students: students}
  end

  describe "Index" do
    setup [:create_students]

    test "lists all students", %{conn: conn, students: students} do
      {:ok, _index_live, html} = live(conn, ~p"/students")

      assert html =~ "Listing Students"
      assert html =~ students.name
    end

    test "saves new students", %{conn: conn} do
      {:ok, index_live, _html} = live(conn, ~p"/students")

      assert {:ok, form_live, _} =
               index_live
               |> element("a", "New Students")
               |> render_click()
               |> follow_redirect(conn, ~p"/students/new")

      assert render(form_live) =~ "New Students"

      assert form_live
             |> form("#students-form", students: @invalid_attrs)
             |> render_change() =~ "can&#39;t be blank"

      assert {:ok, index_live, _html} =
               form_live
               |> form("#students-form", students: @create_attrs)
               |> render_submit()
               |> follow_redirect(conn, ~p"/students")

      html = render(index_live)
      assert html =~ "Students created successfully"
      assert html =~ "some name"
    end

    test "updates students in listing", %{conn: conn, students: students} do
      {:ok, index_live, _html} = live(conn, ~p"/students")

      assert {:ok, form_live, _html} =
               index_live
               |> element("#students-#{students.id} a", "Edit")
               |> render_click()
               |> follow_redirect(conn, ~p"/students/#{students}/edit")

      assert render(form_live) =~ "Edit Students"

      assert form_live
             |> form("#students-form", students: @invalid_attrs)
             |> render_change() =~ "can&#39;t be blank"

      assert {:ok, index_live, _html} =
               form_live
               |> form("#students-form", students: @update_attrs)
               |> render_submit()
               |> follow_redirect(conn, ~p"/students")

      html = render(index_live)
      assert html =~ "Students updated successfully"
      assert html =~ "some updated name"
    end

    test "deletes students in listing", %{conn: conn, students: students} do
      {:ok, index_live, _html} = live(conn, ~p"/students")

      assert index_live |> element("#students-#{students.id} a", "Delete") |> render_click()
      refute has_element?(index_live, "#students-#{students.id}")
    end
  end

  describe "Show" do
    setup [:create_students]

    test "displays students", %{conn: conn, students: students} do
      {:ok, _show_live, html} = live(conn, ~p"/students/#{students}")

      assert html =~ "Show Students"
      assert html =~ students.name
    end

    test "updates students and returns to show", %{conn: conn, students: students} do
      {:ok, show_live, _html} = live(conn, ~p"/students/#{students}")

      assert {:ok, form_live, _} =
               show_live
               |> element("a", "Edit")
               |> render_click()
               |> follow_redirect(conn, ~p"/students/#{students}/edit?return_to=show")

      assert render(form_live) =~ "Edit Students"

      assert form_live
             |> form("#students-form", students: @invalid_attrs)
             |> render_change() =~ "can&#39;t be blank"

      assert {:ok, show_live, _html} =
               form_live
               |> form("#students-form", students: @update_attrs)
               |> render_submit()
               |> follow_redirect(conn, ~p"/students/#{students}")

      html = render(show_live)
      assert html =~ "Students updated successfully"
      assert html =~ "some updated name"
    end
  end
end
