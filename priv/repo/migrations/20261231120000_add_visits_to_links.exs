defmodule FactoryPilot.Repo.Migrations.AddVisitsToLinks do
  use Ecto.Migration

  def change do
    alter table(:links) do
      add :visits, :integer, null: false, default: 0
    end
  end
end
