defmodule TasksWeb.PageController do
  use TasksWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
