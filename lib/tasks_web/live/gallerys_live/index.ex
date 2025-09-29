defmodule TasksWeb.GallerysLive.Index do
  use TasksWeb, :live_view

  alias Tasks.Gallery

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash}>
      <.header>
        Listing Gallerys
        <:actions>
          <.button variant="primary" navigate={~p"/gallerys/new"}>
            <.icon name="hero-plus" /> New Gallerys
          </.button>
        </:actions>
      </.header>

      <.table
        id="gallerys"
        rows={@streams.gallerys_collection}
        row_click={fn {_id, gallerys} -> JS.navigate(~p"/gallerys/#{gallerys}") end}
      >
        <:col :let={{_id, gallerys}} label="Album name">{gallerys.album_name}</:col>
        <:col :let={{_id, gallerys}} label="Artist name">{gallerys.artist_name}</:col>
        <:col :let={{_id, gallerys}} label="Description">{gallerys.description}</:col>
        <:col :let={{_id, gallerys}} label="Image">
          <img src={gallerys.image} alt="Mustafa is Cool" />
        </:col>
        <:action :let={{_id, gallerys}}>
          <div class="sr-only">
            <.link navigate={~p"/gallerys/#{gallerys}"}>Show</.link>
          </div>
          <.link navigate={~p"/gallerys/#{gallerys}/edit"}>Edit</.link>
        </:action>
        <:action :let={{id, gallerys}}>
          <.link
            phx-click={JS.push("delete", value: %{id: gallerys.id}) |> hide("##{id}")}
            data-confirm="Are you sure?"
          >
            Delete
          </.link>
        </:action>
      </.table>
    </Layouts.app>
    """
  end

  @impl true
  def mount(_params, _session, socket) do
    {:ok,
     socket
     |> assign(:page_title, "Listing Gallerys")
     |> allow_upload(:photo, accept: ~w(.png .jpg .jpeg .heif), max_entries: 1)
     |> stream(:gallerys_collection, list_gallerys())}
  end

  @impl true
  def handle_event("delete", %{"id" => id}, socket) do
    gallerys = Gallery.get_gallerys!(id)
    {:ok, _} = Gallery.delete_gallerys(gallerys)

    {:noreply, stream_delete(socket, :gallerys_collection, gallerys)}
  end

  defp list_gallerys() do
    Gallery.list_gallerys()
  end
end
