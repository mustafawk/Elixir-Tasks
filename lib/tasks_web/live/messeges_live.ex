defmodule TasksWeb.MessegesLive do
  use TasksWeb, :live_view

  alias Tasks.Messeges
  alias Tasks.Messeges.Messege
  alias Tasks.Accounts

  @impl true
  def mount(_params, session, socket) do
    {user, _ts} = Accounts.get_user_by_session_token(session["user_token"])

    if connected?(socket) do
      Messeges.subscribe_messeges()
    end

    {:ok,
     socket
     |> assign(:user, user)
     |> assign(:messeges, Messeges.list_all())
     |> assign(:changeset, Messeges.change_messege(%Messege{}))}
  end

  @impl true
  def handle_event("send", %{"messege" => %{"content" => content}}, socket) do
    user = socket.assigns.user
    params = %{content: content, user_id: user.id}

    case Messeges.create_messege(params) do
      {:ok, _messege} ->
        {:noreply, socket}

      {:error, changeset} ->
        {:noreply, assign(socket, :changeset, changeset)}
    end
  end

  @impl true
  def handle_info({:created, %Messege{} = messege}, socket) do
    messege = Tasks.Repo.preload(messege, :user)
    {:noreply, update(socket, :messeges, fn msgs -> msgs ++ [messege] end)}
  end

  def handle_info({:updated, %Messege{} = message}, socket) do
    {:noreply,
     update(socket, :messeges, fn msgs ->
       Enum.map(msgs, fn m -> if m.id == message.id, do: message, else: m end)
     end)}
  end

  def handle_info({:deleted, %Messege{} = message}, socket) do
    {:noreply,
     update(socket, :messeges, fn msgs ->
       Enum.reject(msgs, &(&1.id == message.id))
     end)}
  end
end
