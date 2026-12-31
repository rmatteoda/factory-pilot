defmodule FactoryPilot.Links do
  @moduledoc """
  The Links context: creating short links, looking them up by slug and counting
  their visits.
  """
  import Ecto.Query

  alias FactoryPilot.Links.Link
  alias FactoryPilot.Repo

  @doc """
  Returns the link with the given slug, or `nil` when there is none.
  """
  @spec get_link_by_slug(String.t()) :: Link.t() | nil
  def get_link_by_slug(slug), do: Repo.get_by(Link, slug: slug)

  @doc """
  Creates a link from `attrs` (`url` and `slug`).
  """
  @spec create_link(map()) :: {:ok, Link.t()} | {:error, Ecto.Changeset.t()}
  def create_link(attrs) do
    %Link{}
    |> Link.changeset(attrs)
    |> Repo.insert()
  end

  @doc """
  Adds one visit to `link`.

  The database does the increment, so simultaneous visits are not lost.
  """
  @spec record_visit(Link.t()) :: :ok
  def record_visit(%Link{id: id}) do
    Repo.update_all(from(l in Link, where: l.id == ^id), inc: [visits: 1])
    :ok
  end
end
