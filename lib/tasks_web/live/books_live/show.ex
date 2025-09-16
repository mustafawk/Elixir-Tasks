defmodule TasksWeb.BooksLive.Show do
  use TasksWeb, :live_view

  alias Tasks.Book

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash}>
      <.header>
        Books {@books.id}
        <:subtitle>This is a books record from your database.</:subtitle>
        <:actions>
          <.button navigate={~p"/books"}>
            <.icon name="hero-arrow-left" />
          </.button>
          <.button variant="primary" navigate={~p"/books/#{@books}/edit?return_to=show"}>
            <.icon name="hero-pencil-square" /> Edit books
          </.button>
        </:actions>
      </.header>

      <.list>
        <:item title="Title">{@books.title}</:item>
        <:item title="Author">{@books.author}</:item>
        <:item title="Summary">{@books.summary}</:item>
      </.list>
    </Layouts.app>
    """
  end

  @impl true
  def mount(%{"id" => id}, _session, socket) do
    {:ok,
     socket
     |> assign(:page_title, "Show Books")
     |> assign(:books, Book.get_books!(id))}
  end
end
