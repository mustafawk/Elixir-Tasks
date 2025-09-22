defmodule TasksWeb.StudentsLive.Show do
  use TasksWeb, :live_view

  alias Tasks.Student

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash}>
      <.header>
        Students {@students.id}
        <:subtitle>This is a students record from your database.</:subtitle>
        <:actions>
          <.button navigate={~p"/students"}>
            <.icon name="hero-arrow-left" />
          </.button>
          <.button variant="primary" navigate={~p"/students/#{@students}/edit?return_to=show"}>
            <.icon name="hero-pencil-square" /> Edit students
          </.button>
        </:actions>
      </.header>

      <.list>
        <:item title="Name">{@students.name}</:item>
        <:item title="Roll number">{@students.roll_number}</:item>
        <:item title="Department">{@students.department}</:item>
      </.list>
    </Layouts.app>
    """
  end

  @impl true
  def mount(%{"id" => id}, _session, socket) do
    {:ok,
     socket
     |> assign(:page_title, "Show Students")
     |> assign(:students, Student.get_students!(id))}
  end
end
