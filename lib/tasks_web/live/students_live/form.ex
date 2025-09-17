defmodule TasksWeb.StudentsLive.Form do
  use TasksWeb, :live_view

  alias Tasks.Student
  alias Tasks.Student.Students

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash}>
      <.header>
        {@page_title}
        <:subtitle>Use this form to manage students records in your database.</:subtitle>
      </.header>

      <.form for={@form} id="students-form" phx-change="validate" phx-submit="save">
        <.input field={@form[:name]} type="text" label="Name" />
        <.input field={@form[:roll_number]} type="text" label="Roll number" />
        <.input field={@form[:department]} type="text" label="Department" />
        <footer>
          <.button phx-disable-with="Saving..." variant="primary">Save Students</.button>
          <.button navigate={return_path(@return_to, @students)}>Cancel</.button>
        </footer>
      </.form>
    </Layouts.app>
    """
  end

  @impl true
  def mount(params, _session, socket) do
    {:ok,
     socket
     |> assign(:return_to, return_to(params["return_to"]))
     |> apply_action(socket.assigns.live_action, params)}
  end

  defp return_to("show"), do: "show"
  defp return_to(_), do: "index"

  defp apply_action(socket, :edit, %{"id" => id}) do
    students = Student.get_students!(id)

    socket
    |> assign(:page_title, "Edit Students")
    |> assign(:students, students)
    |> assign(:form, to_form(Student.change_students(students)))
  end

  defp apply_action(socket, :new, _params) do
    students = %Students{}

    socket
    |> assign(:page_title, "New Students")
    |> assign(:students, students)
    |> assign(:form, to_form(Student.change_students(students)))
  end

  @impl true
  def handle_event("validate", %{"students" => students_params}, socket) do
    changeset = Student.change_students(socket.assigns.students, students_params)
    {:noreply, assign(socket, form: to_form(changeset, action: :validate))}
  end

  def handle_event("save", %{"students" => students_params}, socket) do
    save_students(socket, socket.assigns.live_action, students_params)
  end

  defp save_students(socket, :edit, students_params) do
    case Student.update_students(socket.assigns.students, students_params) do
      {:ok, students} ->
        {:noreply,
         socket
         |> put_flash(:info, "Students updated successfully")
         |> push_navigate(to: return_path(socket.assigns.return_to, students))}

      {:error, %Ecto.Changeset{} = changeset} ->
        {:noreply, assign(socket, form: to_form(changeset))}
    end
  end

  defp save_students(socket, :new, students_params) do
    case Student.create_students(students_params) do
      {:ok, students} ->
        {:noreply,
         socket
         |> put_flash(:info, "Students created successfully")
         |> push_navigate(to: return_path(socket.assigns.return_to, students))}

      {:error, %Ecto.Changeset{} = changeset} ->
        {:noreply, assign(socket, form: to_form(changeset))}
    end
  end

  defp return_path("index", _students), do: ~p"/students"
  defp return_path("show", students), do: ~p"/students/#{students}"
end
