defmodule Tasks.MessegesTest do
  use Tasks.DataCase

  alias Tasks.Messeges

  describe "messeges" do
    alias Tasks.Messeges.Messege

    import Tasks.AccountsFixtures, only: [user_scope_fixture: 0]
    import Tasks.MessegesFixtures

    @invalid_attrs %{content: nil}

    test "list_messeges/1 returns all scoped messeges" do
      scope = user_scope_fixture()
      other_scope = user_scope_fixture()
      messege = messege_fixture(scope)
      other_messege = messege_fixture(other_scope)
      assert Messeges.list_messeges(scope) == [messege]
      assert Messeges.list_messeges(other_scope) == [other_messege]
    end

    test "get_messege!/2 returns the messege with given id" do
      scope = user_scope_fixture()
      messege = messege_fixture(scope)
      other_scope = user_scope_fixture()
      assert Messeges.get_messege!(scope, messege.id) == messege
      assert_raise Ecto.NoResultsError, fn -> Messeges.get_messege!(other_scope, messege.id) end
    end

    test "create_messege/2 with valid data creates a messege" do
      valid_attrs = %{content: "some content"}
      scope = user_scope_fixture()

      assert {:ok, %Messege{} = messege} = Messeges.create_messege(scope, valid_attrs)
      assert messege.content == "some content"
      assert messege.user_id == scope.user.id
    end

    test "create_messege/2 with invalid data returns error changeset" do
      scope = user_scope_fixture()
      assert {:error, %Ecto.Changeset{}} = Messeges.create_messege(scope, @invalid_attrs)
    end

    test "update_messege/3 with valid data updates the messege" do
      scope = user_scope_fixture()
      messege = messege_fixture(scope)
      update_attrs = %{content: "some updated content"}

      assert {:ok, %Messege{} = messege} = Messeges.update_messege(scope, messege, update_attrs)
      assert messege.content == "some updated content"
    end

    test "update_messege/3 with invalid scope raises" do
      scope = user_scope_fixture()
      other_scope = user_scope_fixture()
      messege = messege_fixture(scope)

      assert_raise MatchError, fn ->
        Messeges.update_messege(other_scope, messege, %{})
      end
    end

    test "update_messege/3 with invalid data returns error changeset" do
      scope = user_scope_fixture()
      messege = messege_fixture(scope)
      assert {:error, %Ecto.Changeset{}} = Messeges.update_messege(scope, messege, @invalid_attrs)
      assert messege == Messeges.get_messege!(scope, messege.id)
    end

    test "delete_messege/2 deletes the messege" do
      scope = user_scope_fixture()
      messege = messege_fixture(scope)
      assert {:ok, %Messege{}} = Messeges.delete_messege(scope, messege)
      assert_raise Ecto.NoResultsError, fn -> Messeges.get_messege!(scope, messege.id) end
    end

    test "delete_messege/2 with invalid scope raises" do
      scope = user_scope_fixture()
      other_scope = user_scope_fixture()
      messege = messege_fixture(scope)
      assert_raise MatchError, fn -> Messeges.delete_messege(other_scope, messege) end
    end

    test "change_messege/2 returns a messege changeset" do
      scope = user_scope_fixture()
      messege = messege_fixture(scope)
      assert %Ecto.Changeset{} = Messeges.change_messege(scope, messege)
    end
  end
end
