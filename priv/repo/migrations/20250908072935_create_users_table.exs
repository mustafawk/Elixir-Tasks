defmodule Tasks.Repo.Migrations.CreateUsersTable do
  use Ecto.Migration

  def change do
    create table(:tasks) do

      add :name, :string
      add :desc, :string
      add :status, :boolean, default: false

      timestamps(type: :utc_datetime)
    end
  end

end
