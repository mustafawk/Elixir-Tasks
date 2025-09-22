defmodule TasksWeb.ListLive.Show do
  use TasksWeb, :live_view

  alias Tasks.Lists

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash}>
      <.header>
        List {@list.id}
        <:subtitle>This is a list record from your database.</:subtitle>
        <:actions>
          <.button navigate={~p"/lists"}>
            <.icon name="hero-arrow-left" />
          </.button>
          <.button variant="primary" navigate={~p"/lists/#{@list}/edit?return_to=show"}>
            <.icon name="hero-pencil-square" /> Edit list
          </.button>
        </:actions>
      </.header>

      <.list>
        <:item title="Name">{@list.name}</:item>
        <:item title="Desc">{@list.desc}</:item>
        <:item title="Status">
          <%= case @list.status do %>
            <% 1 -> %>
              Pending
            <% 2-> %>
              In Progress
            <% 3-> %>
              Completed
          <% end %>
        </:item>
      </.list>
    </Layouts.app>
    """
  end

  @impl true
  def mount(%{"id" => id}, _session, socket) do
    {:ok,
     socket
     |> assign(:page_title, "Show List")
     |> assign(:list, Lists.get_list!(id))}
  end
end
