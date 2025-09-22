defmodule Tasks.Workers.CompleteJob do
  use Oban.Worker, queue: :default

  alias Tasks.Repo
  alias Tasks.Lists.List

  @impl Oban.Worker
  def perform(%Oban.Job{args: %{"list_id" => id}}) do
    case Repo.get(List, id) do
      nil ->
        IO.puts("List #{id} already deleted")
        :ok

      %List{status: 3} = list ->
        Repo.delete!(list)
        IO.puts("Deleted completed list #{id}")
        :ok

      _ ->
        IO.puts("List #{id} is not completed, skipping deletion")
        :ok
    end
  end
end
