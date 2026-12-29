defmodule FactoryPilot.Links do
  @moduledoc """
  The Links context: creating short links and looking them up by slug.
  """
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
end
