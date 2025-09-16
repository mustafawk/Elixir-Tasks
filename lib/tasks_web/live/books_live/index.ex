defmodule TasksWeb.BooksLive.Index do
  use TasksWeb, :live_view

  alias Tasks.Book

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash}>
      <.header>
        Listing Books
        <:actions>
          <.button variant="primary" navigate={~p"/books/new"}>
            <.icon name="hero-plus" /> New Books
          </.button>
        </:actions>
      </.header>

      <.table
        id="books"
        rows={@streams.books_collection}
        row_click={fn {_id, books} -> JS.navigate(~p"/books/#{books}") end}
      >
        <:col :let={{_id, books}} label="Sr#">{books.id}</:col>
        <:col :let={{_id, books}} label="Title">{books.title}</:col>
        <:col :let={{_id, books}} label="Author">{books.author}</:col>
        <:col :let={{_id, books}} label="Summary">{books.summary}</:col>
        <:action :let={{_id, books}}>
          <div class="sr-only">
            <.link navigate={~p"/books/#{books}"}>Show</.link>
          </div>
          <.link navigate={~p"/books/#{books}/edit"}>Edit</.link>
        </:action>
        <:action :let={{id, books}}>
          <.link
            phx-click={JS.push("delete", value: %{id: books.id}) |> hide("##{id}")}
            data-confirm="Are you sure?"
          >
            Delete
          </.link>
        </:action>

      </.table>
      <div style="display: flex; justify-content: space-between; align-items: center; width: 100%; padding: 10px; box-sizing: border-box;">
        <.button navigate={~p"/books?page=#{@page.page_number - 1}"}>Prev</.button>
        {@page.page_number}/{@page.total_pages}
        <.button navigate={~p"/books?page=#{@page.page_number + 1}"}>Next</.button>
      </div>


    </Layouts.app>
    """
  end

  @impl true
  def mount(params, _session, socket) do
    {:ok,
     socket
     |> assign(:page_title, "Listing Books")
     |> stream(:books_collection, Book.list_books_paginated(params))}
  end

   @impl true
   def handle_params(params, _url, socket) do
      page = Book.list_books_paginated(params)
      {:noreply, assign(socket, :page, page)}
   end

  @impl true
  def handle_event("delete", %{"id" => id}, socket) do
    books = Book.get_books!(id)
    {:ok, _} = Book.delete_books(books)

    {:noreply, stream_delete(socket, :books_collection, books)}
  end

  defp list_books() do
    Book.list_books()
  end
end
