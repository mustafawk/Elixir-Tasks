defmodule Tasks.Workers.CompleteJob do
  use Oban.Worker, queue: :default

  alias Tasks.Repo
  alias Tasks.Lists.List

  @impl Oban.Worker
  def perform(%Oban.Job{args: %{"list_id" => id}}) do
    case Repo.get(List, id) do
      nil ->
        :ok

      %List{status: 3} = list ->
        Repo.delete!(list)
        :ok

      _ ->
        :ok
    end
  end
end
