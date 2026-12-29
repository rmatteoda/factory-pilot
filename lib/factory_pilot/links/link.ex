defmodule FactoryPilot.Links.Link do
  @moduledoc """
  A short link: `slug` redirects to `url`.
  """
  use Ecto.Schema
  import Ecto.Changeset

  @type t :: %__MODULE__{}

  schema "links" do
    field :url, :string
    field :slug, :string

    timestamps(type: :utc_datetime, updated_at: false)
  end

  @doc """
  Builds a changeset for creating a link.
  """
  @spec changeset(t(), map()) :: Ecto.Changeset.t()
  def changeset(link, attrs) do
    link
    |> cast(attrs, [:url, :slug])
    |> validate_required([:url, :slug])
    |> unique_constraint(:slug)
  end
end
