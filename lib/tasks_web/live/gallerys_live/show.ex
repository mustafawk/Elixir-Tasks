defmodule TasksWeb.GallerysLive.Show do
  use TasksWeb, :live_view

  alias Tasks.Gallery

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash}>
      <.header>
        Gallerys {@gallerys.id}
        <:subtitle>This is a gallerys record from your database.</:subtitle>
        <:actions>
          <.button navigate={~p"/gallerys"}>
            <.icon name="hero-arrow-left" />
          </.button>
          <.button variant="primary" navigate={~p"/gallerys/#{@gallerys}/edit?return_to=show"}>
            <.icon name="hero-pencil-square" /> Edit gallerys
          </.button>
        </:actions>
      </.header>

      <.list>
        <:item title="Album name">{@gallerys.album_name}</:item>
        <:item title="Artist name">{@gallerys.artist_name}</:item>
        <:item title="Description">{@gallerys.description}</:item>
        <:item title="Image"><img src={@gallerys.image} /></:item>
      </.list>
    </Layouts.app>
    """
  end

  @impl true
  def mount(%{"id" => id}, _session, socket) do
    {:ok,
     socket
     |> assign(:page_title, "Show Gallerys")
     |> assign(:gallerys, Gallery.get_gallerys!(id))}
  end
end
