defmodule FactoryPilotWeb.RedirectControllerTest do
  use FactoryPilotWeb.ConnCase, async: true

  alias FactoryPilot.Links

  test "GET /:slug redirects to the link's url", %{conn: conn} do
    {:ok, _} = Links.create_link(%{url: "https://hex.pm", slug: "hex"})
    conn = get(conn, ~p"/hex")
    assert redirected_to(conn, 302) == "https://hex.pm"
  end

  test "GET /:slug answers 404 for an unknown slug", %{conn: conn} do
    conn = get(conn, ~p"/missing")
    assert response(conn, 404) == "Not found"
  end
end
