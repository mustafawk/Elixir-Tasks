defmodule TasksWeb.TodoLive do
  use TasksWeb, :live_view
  alias Tasks.Todos
  alias Tasks.Todo.Task

  def mount(_params, _session, socket) do
    {:ok, assign(socket, tasks: Todos.list_tasks(), new_task: %Task{})}
  end

  def render(assigns) do
    ~H"""
     <div class = "container" style="max-width: 600px; margin: auto; padding: 20px; border: 1px solid #ccc; border-radius: 10px; box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);">
      <h1 class = "text-center">Todo List</h1>
       <form phx-submit="add_task" class = "mb-4 flex gap-2 justify-center items-center ">
        <input name="task[name]" placeholder="Name" />
        <input name="task[desc]" placeholder="Description" />
        <br>
        <button type="submit">Add Task</button>
      </form>
      <ul class = "list-none p-0">
        <%= for task <- @tasks do %>
          <li>
            <strong><%= task.name %></strong>: <%= task.desc %> - <%= if task.status, do: "Completed", else: "Pending" %>
            <button type="checkbox" phx-click="cng">Change Status</button>
          </li>
        <% end %>
      </ul>
      <button class="rounded color-bg-red hover" phx-click="del_task">Delete</button>

     </div>


    """
  end

  def handle_event("add_task", %{"task" => %{"name" => name, "desc" => desc}}, socket) do
    value = {name, desc, "false"}
    case Todos.create_tasks(value) do
      {:ok, _task} ->
        {:noreply, assign(socket, tasks: Todos.list_tasks())}
      {:error, _reason} ->
        {:noreply, socket}
    end
  end

  def handle_event("del_task", _value, socket) do
    [task | _] = socket.assigns.tasks
    case Todos.delete_task(task) do
      {:ok, _task} ->
        {:noreply, assign(socket, tasks: Todos.list_tasks())}
      {:error, _reason} ->
        {:noreply, socket}
    end
  end

  def handle_event("cng", _value, socket) do
    [task | _] = socket.assigns.tasks
    case Todos.update_task(task, %{status: !task.status}) do
      {:ok, _task} ->
        {:noreply, assign(socket, tasks: Todos.list_tasks())}
      {:error, _reason} ->
        {:noreply, socket}
    end
  end

end
