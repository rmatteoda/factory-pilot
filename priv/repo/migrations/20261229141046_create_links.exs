defmodule FactoryPilot.Repo.Migrations.CreateLinks do
  use Ecto.Migration

  def change do
    create table(:links) do
      add :url, :text, null: false
      add :slug, :string, null: false

      timestamps(type: :utc_datetime, updated_at: false)
    end

    create unique_index(:links, [:slug])
  end
end
