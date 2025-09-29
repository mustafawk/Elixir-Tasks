defmodule Tasks.Todos do
  import Ecto.Query, warn: false
  alias Tasks.Repo
  alias Tasks.Todo.Task

  # Create
  def create_tasks do
    %Task{}
    |> Task.changeset(%{name: "New Task", desc: "Task Description", status: false})
    |> Repo.insert()
  end

  def create_tasks({n, d, _s}) do
    %Task{}
    |> Task.changeset(%{name: n, desc: d, status: "false"})
    |> Repo.insert()
  end

  def list_tasks do
    Repo.all(Task)
  end

  # Update
  def update_task(%Task{} = task, attrs) do
    task
    |> Task.changeset(attrs)
    |> Repo.update()
  end

  # Delete
  def delete_task(%Task{} = task) do
    Repo.delete(task)
  end

  def del_by_id(id) do
    case Repo.get(Tasks.Todo.Task, id) do
      nil -> {:Mustafa_You_MessedUp}
      task -> Repo.delete(task)
    end
  end
end
