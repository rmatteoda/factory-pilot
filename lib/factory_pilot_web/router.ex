defmodule FactoryPilotWeb.Router do
  use FactoryPilotWeb, :router

  pipeline :browser do
    plug :accepts, ["html"]
    plug :fetch_session
    plug :fetch_live_flash
    plug :put_root_layout, html: {FactoryPilotWeb.Layouts, :root}
    plug :protect_from_forgery
    plug :put_secure_browser_headers
  end

  pipeline :api do
    plug :accepts, ["json"]
  end

  scope "/", FactoryPilotWeb do
    pipe_through :browser

    get "/", PageController, :home
    get "/:slug", RedirectController, :show
  end

  # Other scopes may use custom stacks.
  # scope "/api", FactoryPilotWeb do
  #   pipe_through :api
  # end
end
