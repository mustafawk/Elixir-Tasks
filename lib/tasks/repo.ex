defmodule Tasks.Repo do
  use Ecto.Repo,
    otp_app: :tasks,
    adapter: Ecto.Adapters.Postgres

  use Scrivener, page_size: 10
end

# query = from b in Book, order_by: [asc: b.inserted_at, asc: b.id]

# page = Tasks.Repo.paginate(query, cursor_fields: [:inserted_at, :id, :title, :author, :summary], limit: 10)
