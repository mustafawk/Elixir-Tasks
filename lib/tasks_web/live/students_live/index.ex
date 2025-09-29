defmodule TasksWeb.StudentsLive.Index do
  use TasksWeb, :live_view

  alias Tasks.Student

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash}>
      <.header>
        Student List
        <div style="display: flex; align-items: center; border-radius: 5px; padding: 5px;  background-color: #103b47ff;">
          <form action="search" phx-change="search" phx-click="search" id="12">
            <input
              phx-click="search"
              type="text"
              id="fname"
              name="fname"
              style="background-color: #ffffffff; border-radius: 10px; color: black"
            />
            <select name="opt" id="opt" form="12" style="text-color: black">
              <option value="nn">Name</option>
              <option value="rr">Roll Number</option>
              <option value="dd">Department</option>
            </select>
          </form>
        </div>
        <:actions>
          <.button variant="primary" navigate={~p"/students/new"}>
            <.icon name="hero-plus" /> New Students
          </.button>
        </:actions>
      </.header>

      <.table
        id="students"
        rows={@streams.students_collection}
        row_click={fn {_id, students} -> JS.navigate(~p"/students/#{students}") end}
      >
        <:col :let={{_id, students}} label="Name">{students.name}</:col>
        <:col :let={{_id, students}} label="Roll number">{students.roll_number}</:col>
        <:col :let={{_id, students}} label="Department">{students.department}</:col>
        <:action :let={{_id, students}}>
          <div class="sr-only">
            <.link navigate={~p"/students/#{students}"}>Show</.link>
          </div>
          <.link navigate={~p"/students/#{students}/edit"}>Edit</.link>
        </:action>
        <:action :let={{id, students}}>
          <.link
            phx-click={JS.push("delete", value: %{id: students.id}) |> hide("##{id}")}
            data-confirm="Are you sure?"
          >
            Delete
          </.link>
        </:action>
      </.table>
    </Layouts.app>
    """
  end

  @impl true
  def mount(_params, _session, socket) do
    {:ok,
     socket
     |> assign(:page_title, "Listing Students")
     |> stream(:students_collection, list_students())}
  end

  @impl true
  def handle_event("search", %{"value" => ""}, socket) do
    {:noreply, stream(socket, :students_collection, list_students())}
  end

  @impl true
  def handle_event("search", %{"fname" => fname, "opt" => opt}, socket) do
    search = Student.search_students(fname, opt)
    {:noreply, stream(socket, :students_collection, search, reset: true)}
  end

  @impl true
  def handle_event("delete", %{"id" => id}, socket) do
    students = Student.get_students!(id)
    {:ok, _} = Student.delete_students(students)

    {:noreply, stream_delete(socket, :students_collection, students)}
  end

  defp list_students() do
    Student.list_students()
  end
end
