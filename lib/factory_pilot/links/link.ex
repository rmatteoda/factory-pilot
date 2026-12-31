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
    field :visits, :integer, default: 0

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
    |> validate_format(:slug, ~r/\A[a-z0-9-]{3,50}\z/,
      message: "must be 3 to 50 lowercase letters, numbers or hyphens"
    )
    |> normalize_url()
    |> unique_constraint(:slug)
  end

  defp normalize_url(changeset) do
    case get_change(changeset, :url) do
      nil -> changeset
      url -> url |> String.trim() |> URI.new() |> put_normalized_url(changeset)
    end
  end

  defp put_normalized_url({:ok, %URI{scheme: scheme, host: host} = uri}, changeset)
       when is_binary(scheme) and is_binary(host) and host != "" do
    scheme = String.downcase(scheme)

    if scheme in ["http", "https"] do
      put_change(
        changeset,
        :url,
        URI.to_string(%{uri | scheme: scheme, host: String.downcase(host)})
      )
    else
      add_url_error(changeset)
    end
  end

  defp put_normalized_url(_result, changeset), do: add_url_error(changeset)

  defp add_url_error(changeset),
    do: add_error(changeset, :url, "must be a valid http or https URL")
end
