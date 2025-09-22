defmodule Tasks.Gallery do
  @moduledoc """
  The Gallery context.
  """

  import Ecto.Query, warn: false
  alias Tasks.Repo

  alias Tasks.Gallery.Gallerys

  @doc """
  Returns the list of gallerys.

  ## Examples

      iex> list_gallerys()
      [%Gallerys{}, ...]

  """
  def list_gallerys do
    Repo.all(Gallerys)
  end

  @doc """
  Gets a single gallerys.

  Raises `Ecto.NoResultsError` if the Gallerys does not exist.

  ## Examples

      iex> get_gallerys!(123)
      %Gallerys{}

      iex> get_gallerys!(456)
      ** (Ecto.NoResultsError)

  """
  def get_gallerys!(id), do: Repo.get!(Gallerys, id)

  @doc """
  Creates a gallerys.

  ## Examples

      iex> create_gallerys(%{field: value})
      {:ok, %Gallerys{}}

      iex> create_gallerys(%{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def create_gallerys(attrs) do
    %Gallerys{}
    |> Gallerys.changeset(attrs)
    |> Repo.insert()
  end

  @doc """
  Updates a gallerys.

  ## Examples

      iex> update_gallerys(gallerys, %{field: new_value})
      {:ok, %Gallerys{}}

      iex> update_gallerys(gallerys, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def update_gallerys(%Gallerys{} = gallerys, attrs) do
    gallerys
    |> Gallerys.changeset(attrs)
    |> Repo.update()
  end

  @doc """
  Deletes a gallerys.

  ## Examples

      iex> delete_gallerys(gallerys)
      {:ok, %Gallerys{}}

      iex> delete_gallerys(gallerys)
      {:error, %Ecto.Changeset{}}

  """
  def delete_gallerys(%Gallerys{} = gallerys) do
    Repo.delete(gallerys)
  end

  @doc """
  Returns an `%Ecto.Changeset{}` for tracking gallerys changes.

  ## Examples

      iex> change_gallerys(gallerys)
      %Ecto.Changeset{data: %Gallerys{}}

  """
  def change_gallerys(%Gallerys{} = gallerys, attrs \\ %{}) do
    Gallerys.changeset(gallerys, attrs)
  end
end
