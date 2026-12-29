defmodule FactoryPilotWeb.PageController do
  use FactoryPilotWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
