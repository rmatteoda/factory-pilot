# Script for populating the database. You can run it as:
#
#     mix run priv/repo/seeds.exs
#
# Inside the script, you can read and write to any of your
# repositories directly:
#
#     FactoryPilot.Repo.insert!(%FactoryPilot.SomeSchema{})
#
# We recommend using the bang functions (`insert!`, `update!`
# and so on) as they will fail if something goes wrong.

alias FactoryPilot.Links.Link
alias FactoryPilot.Repo

for {slug, url} <- [
      {"elixir", "https://elixir-lang.org"},
      {"phoenix", "https://www.phoenixframework.org"},
      {"hex", "https://hex.pm"}
    ] do
  Repo.insert!(%Link{slug: slug, url: url}, on_conflict: :nothing, conflict_target: :slug)
end
