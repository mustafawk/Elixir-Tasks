defmodule TasksWeb.BooksLive.Form do
  use TasksWeb, :live_view

  alias Tasks.Book
  alias Tasks.Book.Books

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash}>
      <.header>
        {@page_title}
        <:subtitle>Use this form to manage books records in your database.</:subtitle>
      </.header>

      <.form for={@form} id="books-form" phx-change="validate" phx-submit="save">
        <.input field={@form[:title]} type="text" label="Title" />
        <.input field={@form[:author]} type="text" label="Author" />
        <.input field={@form[:summary]} type="textarea" label="Summary" />
        <footer>
          <.button phx-disable-with="Saving..." variant="primary">Save Books</.button>
          <.button navigate={return_path(@return_to, @books)}>Cancel</.button>
        </footer>
      </.form>
    </Layouts.app>
    """
  end

  @impl true
  def mount(params, _session, socket) do
    {:ok,
     socket
     |> assign(:return_to, return_to(params["return_to"]))
     |> apply_action(socket.assigns.live_action, params)}
  end

  defp return_to("show"), do: "show"
  defp return_to(_), do: "index"

  defp apply_action(socket, :edit, %{"id" => id}) do
    books = Book.get_books!(id)

    socket
    |> assign(:page_title, "Edit Books")
    |> assign(:books, books)
    |> assign(:form, to_form(Book.change_books(books)))
  end

  defp apply_action(socket, :new, _params) do
    books = %Books{}

    socket
    |> assign(:page_title, "New Books")
    |> assign(:books, books)
    |> assign(:form, to_form(Book.change_books(books)))
  end

  @impl true
  def handle_event("validate", %{"books" => books_params}, socket) do
    changeset = Book.change_books(socket.assigns.books, books_params)
    {:noreply, assign(socket, form: to_form(changeset, action: :validate))}
  end

  def handle_event("save", %{"books" => books_params}, socket) do
    save_books(socket, socket.assigns.live_action, books_params)
  end

  defp save_books(socket, :edit, books_params) do
    case Book.update_books(socket.assigns.books, books_params) do
      {:ok, books} ->
        {:noreply,
         socket
         |> put_flash(:info, "Books updated successfully")
         |> push_navigate(to: return_path(socket.assigns.return_to, books))}

      {:error, %Ecto.Changeset{} = changeset} ->
        {:noreply, assign(socket, form: to_form(changeset))}
    end
  end

  defp save_books(socket, :new, books_params) do
    case Book.create_books(books_params) do
      {:ok, books} ->
        {:noreply,
         socket
         |> put_flash(:info, "Books created successfully")
         |> push_navigate(to: return_path(socket.assigns.return_to, books))}

      {:error, %Ecto.Changeset{} = changeset} ->
        {:noreply, assign(socket, form: to_form(changeset))}
    end
  end

  defp return_path("index", _books), do: ~p"/books"
  defp return_path("show", books), do: ~p"/books/#{books}"
end
