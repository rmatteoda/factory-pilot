defmodule FactoryPilotWeb.RedirectController do
  use FactoryPilotWeb, :controller

  alias FactoryPilot.Links

  def show(conn, %{"slug" => slug}) do
    case Links.get_link_by_slug(slug) do
      nil ->
        send_resp(conn, :not_found, "Not found")

      link ->
        Links.record_visit(link)
        redirect(conn, external: link.url)
    end
  end
end
