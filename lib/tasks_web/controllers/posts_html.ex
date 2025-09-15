defmodule TasksWeb.PostsHTML do
  use TasksWeb, :html

  embed_templates "posts_html/*"

  @doc """
  Renders a posts form.

  The form is defined in the template at
  posts_html/posts_form.html.heex
  """
  attr :changeset, Ecto.Changeset, required: true
  attr :action, :string, required: true
  attr :return_to, :string, default: nil

  def posts_form(assigns)
end
