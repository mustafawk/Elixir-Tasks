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
        <.live_file_input required style="padding: 10px; font-family: sans-serif;
           border-with: 2px;"
        upload={@uploads.photo} />

        <div>
          <%= for entry <- @uploads.photo.entries do %>
            <div class ="column">
              <.live_img_preview entry={entry} height:80px/>
            </div>
            <div class ="column">
              <progress max="100" value={entry.progress}>{entry.progress}%</progress>
            </div>
            <div class ="column" style="height: 50px">
             <.button type="submit" phx-click="cancel_up" phx-value-ref={entry.ref}  >Cancel</.button>
            </div>
          <%end%>
        </div>

        <footer>
          <.button phx-disable-with="Saving..." variant="primary">Save Gallery</.button>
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
     |> allow_upload( :photo, accept: ~w(.png .jpg .jpeg .heif), max_entries: 1)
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

  def handle_event("cancel_up",%{"ref" => ref}, socket) do
    {:noreply, cancel_upload(socket, :photo, ref)}
  end

 # def handle_event("save", %{"gallerys" => gallerys_params}, socket) do
 #   save_gallerys(socket, socket.assigns.live_action, gallerys_params)
 # end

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

  @impl Phoenix.LiveView
def handle_event("save", %{"gallerys" => gallerys_params}, socket) do
  uploaded_files =
      consume_uploaded_entries(socket, :photo, fn %{path: path}, entry ->
        dest = Path.join([:code.priv_dir(:tasks), "static", "uploads", entry.client_name])
        name=entry.client_name
        File.cp!(path, dest)
        {:ok, ~p"/uploads/#{name}"}
      end)

  gallerys_params =
    case uploaded_files do
      [file | _] -> Map.put(gallerys_params, "image", file)
      _ -> gallerys_params
    end

  save_gallerys(socket, socket.assigns.live_action, gallerys_params)

end

  defp return_path("index", _gallerys), do: ~p"/gallerys"
  defp return_path("show", gallerys), do: ~p"/gallerys/#{gallerys}"
end
