defmodule TasksWeb.TodoLive do
  # Task 1
  use TasksWeb, :live_view
  alias Tasks.Todos
  alias Tasks.Todo.Task

  def mount(_params, _session, socket) do
    {:ok, assign(socket, tasks: Todos.list_tasks(), new_task: %Task{})}
  end

  def render(assigns) do
    ~H"""
    <div style="max-width: 600px; margin: auto; padding: 20px; border: 1px solid; border-radius: 10px;">
      <h1 class="text-center" style=" font-size: 40px; font-family: calibri;">Todo List</h1>
      <form phx-submit="add_task" class="mb-4 flex gap-2 justify-center items-center ">
        <input name="task[name]" placeholder="Name" />
        <input name="task[desc]" placeholder="Description" />
        <br />
        <button
          style="border-radius: 10px; margin: auto; color: white; border: 2px solid; border-color: gold; font-family: roboto; padding: 4px; background-color: green; "
          type="submit"
        >
          Add Task
        </button>
      </form>
      <ul class="list-none p-0">
        <%= for task <- @tasks do %>
          <li>
            <div style="background-color: lightblue; border: 1px solid ;border-radius: 10px; padding: 20px; margin: 10px auto; color: #333; font-family: Arial, sans-serif; box-sizing: border-box; ">
              <strong style="font-size: 20px; font-family: verdana; text-align: left;"> <%= task.name %></strong>: {task.desc} -
              <a style="text-align: right;">{if task.status, do: "✅", else: "🔲"}</a>
              <button
                style="border-radius: 10px; margin: auto; color: white; border: 2px solid; border-color: gold; font-family: roboto; padding: 4px; background-color: blue;"
                type="submit"
                phx-click="cng"
                phx-value-id={task.id}
              >
                Change Status
              </button>
              <button
                style="border-radius: 10px; margin: auto; color: white; border: 2px solid; border-color:gold; font-family: roboto; padding: 4px; background-color: red;"
                type="submit"
                phx-click="del"
                phx-value-id={task.id}
              >
                Delete
              </button>
              <!--<button style = "border-radius: 10px; margin: auto; color: white; border: 2px solid; border-color:gold; font-family: roboto; padding: 4px; background-color: gold;" type="submit" phx-click="del" phx-value-id={task.id}>Edit</button>  -->
            </div>
          </li>
        <% end %>
      </ul>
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

  def handle_event("cng", %{"id" => id}, socket) do
    task =
      Tasks.Todo.Task
      |> Tasks.Repo.get(String.to_integer(id))

    case Todos.update_task(task, %{status: !task.status}) do
      {:ok, _task} ->
        {:noreply, assign(socket, tasks: Todos.list_tasks())}

      {:error, _reason} ->
        {:noreply, socket}
    end
  end

  def handle_event("del", %{"id" => id}, socket) do
    iid = String.to_integer(id)

    case Todos.del_by_id(iid) do
      {:ok, _task} ->
        {:noreply, assign(socket, tasks: Todos.list_tasks())}

      {:error, _reason} ->
        {:noreply, socket}
    end
  end
end
