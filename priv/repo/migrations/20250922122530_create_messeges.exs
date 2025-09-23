defmodule Tasks.Repo.Migrations.CreateMesseges do
  use Ecto.Migration

  def change do
    create table(:messeges) do
      add :content, :string
      add :user_id, references(:users, on_delete: :nothing)

      timestamps(type: :utc_datetime)
    end

    create index(:messeges, [:user_id])

  end
end
