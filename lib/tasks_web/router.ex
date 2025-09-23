defmodule TasksWeb.Router do
  use TasksWeb, :router

  import TasksWeb.UserAuth

  pipeline :browser do
    plug :accepts, ["html"]
    plug :fetch_session
    plug :fetch_live_flash
    plug :put_root_layout, html: {TasksWeb.Layouts, :root}
    plug :protect_from_forgery
    plug :put_secure_browser_headers
    plug :fetch_current_scope_for_user
  end

  pipeline :api do
    plug :accepts, ["json"]
  end

  scope "/", TasksWeb do
    pipe_through :browser

    get "/", PageController, :home
    resources "/posts", PostsController
    live "/todos", TodoLive
    live "/gallerys", GallerysLive.Index, :index
    live "/gallerys/new", GallerysLive.Form, :new
    live "/gallerys/:id", GallerysLive.Show, :show
    live "/gallerys/:id/edit", GallerysLive.Form, :edit
    live "/books", BooksLive.Index, :index
    live "/books/new", BooksLive.Form, :new
    live "/books/:id", BooksLive.Show, :show
    live "/books/:id/edit", BooksLive.Form, :edit
    live "/students", StudentsLive.Index, :index
    live "/students/new", StudentsLive.Form, :new
    live "/students/:id", StudentsLive.Show, :show
    live "/students/:id/edit", StudentsLive.Form, :edit
    live "/lists", ListLive.Index, :index
    live "/lists/new", ListLive.Form, :new
    live "/lists/:id", ListLive.Show, :show
    live "/lists/:id/edit", ListLive.Form, :edit
    live "/messeges", MessegesLive, :index


  end

  # Other scopes may use custom stacks.
  # scope "/api", TasksWeb do
  #   pipe_through :api
  # end

  # Enable LiveDashboard and Swoosh mailbox preview in development
  if Application.compile_env(:tasks, :dev_routes) do
    # If you want to use the LiveDashboard in production, you should put
    # it behind authentication and allow only admins to access it.
    # If your application does not have an admins-only section yet,
    # you can use Plug.BasicAuth to set up some basic authentication
    # as long as you are also using SSL (which you should anyway).
    import Phoenix.LiveDashboard.Router

    scope "/dev" do
      pipe_through :browser

      live_dashboard "/dashboard", metrics: TasksWeb.Telemetry
      forward "/mailbox", Plug.Swoosh.MailboxPreview
    end
  end

  ## Authentication routes

  scope "/", TasksWeb do
    pipe_through [:browser, :require_authenticated_user]

    live_session :require_authenticated_user,
      on_mount: [{TasksWeb.UserAuth, :require_authenticated}] do
      live "/users/settings", UserLive.Settings, :edit
      live "/users/settings/confirm-email/:token", UserLive.Settings, :confirm_email

    end



    post "/users/update-password", UserSessionController, :update_password
  end

  scope "/", TasksWeb do
    pipe_through [:browser]

    live_session :current_user,
      on_mount: [{TasksWeb.UserAuth, :mount_current_scope}] do
      live "/users/register", UserLive.Registration, :new
      live "/users/log-in", UserLive.Login, :new
      live "/users/log-in/:token", UserLive.Confirmation, :new
    end

    post "/users/log-in", UserSessionController, :create
    delete "/users/log-out", UserSessionController, :delete
  end
end
