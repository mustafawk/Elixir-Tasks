defmodule Tasks.Messeges do
  @moduledoc """
  The Messeges context.
  """

  import Ecto.Query, warn: false
  alias Tasks.Repo

  alias Tasks.Messeges.Messege
  alias Tasks.Accounts.User

  @doc """
  Subscribes to scoped notifications about any messege changes.

  The broadcasted messages match the pattern:

    * {:created, %Messege{}}
    * {:updated, %Messege{}}
    * {:deleted, %Messege{}}

  """

  @topic "mustafa"

  def subscribe_messeges() do
    Phoenix.PubSub.subscribe(Tasks.PubSub, @topic)
  end

  defp broadcast_messege({event, messege}) do
    Phoenix.PubSub.broadcast(Tasks.PubSub, @topic, {event, messege})
    {:ok, messege}
  end

  @doc """
  Returns the list of messeges.

  ## Examples

      iex> list_messeges(scope)
      [%Messege{}, ...]

  """
  def list_messeges(%User{} = user) do
    Repo.all(from m in Messege, where: m.user_id == ^user.id)
  end

  def list_all do
    Repo.all(Messege) |> Repo.preload(:user)
  end

  @doc """
  Gets a single messege.

  Raises `Ecto.NoResultsError` if the Messege does not exist.

  ## Examples

      iex> get_messege!(scope, 123)
      %Messege{}

      iex> get_messege!(scope, 456)
      ** (Ecto.NoResultsError)

  """
  def get_messege!(%User{} = user, id) do
    Repo.get_by!(Messege, id: id, user_id: user.id)
  end

  @doc """
  Creates a messege.

  ## Examples

      iex> create_messege(scope, %{field: value})
      {:ok, %Messege{}}

      iex> create_messege(scope, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def create_messege(attrs) do
    %Messege{}
    |> Messege.changeset(attrs)
    |> Repo.insert()
    |> case do
      {:ok, messege} ->
        broadcast_messege({:created, messege})
        {:ok, messege}

      {:error, changeset} ->
        {:error, changeset}
    end
  end

  @doc """
  Updates a messege.

  ## Examples

      iex> update_messege(scope, messege, %{field: new_value})
      {:ok, %Messege{}}

      iex> update_messege(scope, messege, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def update_messege(%User{} = user, %Messege{} = messege, attrs) do
    true = messege.user_id == user.id
    attrs = Map.put(attrs, :user_id, user.id)

    with {:ok, messege = %Messege{}} <-
           messege
           |> Messege.changeset(attrs)
           |> Repo.update() do
      broadcast_messege({:updated, messege})
      {:ok, messege}
    end
  end

  @doc """
  Deletes a messege.

  ## Examples

      iex> delete_messege(scope, messege)
      {:ok, %Messege{}}

      iex> delete_messege(scope, messege)
      {:error, %Ecto.Changeset{}}

  """
  def delete_messege(%User{} = user, %Messege{} = messege) do
    true = messege.user_id == user.id

    with {:ok, messege = %Messege{}} <-
           Repo.delete(messege) do
      broadcast_messege({:deleted, messege})
      {:ok, messege}
    end
  end

  @doc """
  Returns an `%Ecto.Changeset{}` for tracking messege changes.

  ## Examples

      iex> change_messege(scope, messege)
      %Ecto.Changeset{data: %Messege{}}

  """
  def change_messege(%Messege{} = messege, attrs \\ %{}) do
    messege
    |> Messege.changeset(attrs)
  end
end
