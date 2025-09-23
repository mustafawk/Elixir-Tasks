defmodule Tasks.MessegesFixtures do
  @moduledoc """
  This module defines test helpers for creating
  entities via the `Tasks.Messeges` context.
  """

  @doc """
  Generate a messege.
  """
  def messege_fixture(scope, attrs \\ %{}) do
    attrs =
      Enum.into(attrs, %{
        content: "some content"
      })

    {:ok, messege} = Tasks.Messeges.create_messege(scope, attrs)
    messege
  end
end
