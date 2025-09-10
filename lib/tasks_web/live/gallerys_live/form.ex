defmodule TasksWeb.GallerysLive.Form do
  use TasksWeb, :live_view

  alias Tasks.Gallery
  alias Tasks.Gallery.Gallerys

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash}>
      <.header>
        {@page_title}
        <:subtitle>Use this form to manage gallerys records in your database.</:subtitle>
      </.header>

      <.form for={@form} id="gallerys-form" phx-change="validate" phx-submit="save">
        <.input field={@form[:album_name]} type="text" label="Album name" />
        <.input field={@form[:artist_name]} type="text" label="Artist name" />
        <.input field={@form[:description]} type="text" label="Description" />
        <.input field={@form[:image]} type="text" label="Image" />
        <footer>
          <.button phx-disable-with="Saving..." variant="primary">Save Gallerys</.button>
          <.button navigate={return_path(@return_to, @gallerys)}>Cancel</.button>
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
    gallerys = Gallery.get_gallerys!(id)

    socket
    |> assign(:page_title, "Edit Gallerys")
    |> assign(:gallerys, gallerys)
    |> assign(:form, to_form(Gallery.change_gallerys(gallerys)))
  end

  defp apply_action(socket, :new, _params) do
    gallerys = %Gallerys{}

    socket
    |> assign(:page_title, "New Gallerys")
    |> assign(:gallerys, gallerys)
    |> assign(:form, to_form(Gallery.change_gallerys(gallerys)))
  end

  @impl true
  def handle_event("validate", %{"gallerys" => gallerys_params}, socket) do
    changeset = Gallery.change_gallerys(socket.assigns.gallerys, gallerys_params)
    {:noreply, assign(socket, form: to_form(changeset, action: :validate))}
  end

  def handle_event("save", %{"gallerys" => gallerys_params}, socket) do
    save_gallerys(socket, socket.assigns.live_action, gallerys_params)
  end

  defp save_gallerys(socket, :edit, gallerys_params) do
    case Gallery.update_gallerys(socket.assigns.gallerys, gallerys_params) do
      {:ok, gallerys} ->
        {:noreply,
         socket
         |> put_flash(:info, "Gallerys updated successfully")
         |> push_navigate(to: return_path(socket.assigns.return_to, gallerys))}

      {:error, %Ecto.Changeset{} = changeset} ->
        {:noreply, assign(socket, form: to_form(changeset))}
    end
  end

  defp save_gallerys(socket, :new, gallerys_params) do
    case Gallery.create_gallerys(gallerys_params) do
      {:ok, gallerys} ->
        {:noreply,
         socket
         |> put_flash(:info, "Gallerys created successfully")
         |> push_navigate(to: return_path(socket.assigns.return_to, gallerys))}

      {:error, %Ecto.Changeset{} = changeset} ->
        {:noreply, assign(socket, form: to_form(changeset))}
    end
  end

  defp return_path("index", _gallerys), do: ~p"/gallerys"
  defp return_path("show", gallerys), do: ~p"/gallerys/#{gallerys}"
end
