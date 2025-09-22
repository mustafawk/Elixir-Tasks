defmodule Tasks.ListsFixtures do
  @moduledoc """
  This module defines test helpers for creating
  entities via the `Tasks.Lists` context.
  """

  @doc """
  Generate a list.
  """
  def list_fixture(attrs \\ %{}) do
    {:ok, list} =
      attrs
      |> Enum.into(%{
        desc: "some desc",
        name: "some name",
        status: 42
      })
      |> Tasks.Lists.create_list()

    list
  end
end
