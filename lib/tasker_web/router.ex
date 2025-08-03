defmodule TaskerWeb.Router do
  use TaskerWeb, :router

  pipeline :browser do
    plug :accepts, ["html"]
    plug :fetch_session
    plug :fetch_live_flash
    plug :put_root_layout, html: {TaskerWeb.Layouts, :root}
    plug :protect_from_forgery
    plug :put_secure_browser_headers
  end

  pipeline :api do
    plug :accepts, ["json"]
  end

  pipeline :auth do
    plug Guardian.Plug.Pipeline,
      module: Tasker.Guardian,
      error_handler: TaskerWeb.ErrorHandler

    plug Guardian.Plug.VerifySession
    plug Guardian.Plug.LoadResource, allow_blank: true
  end

  pipeline :require_auth do
    plug TaskerWeb.Plugs.AuthPlug
  end

  pipeline :auth_layout do
    plug :put_root_layout, {TaskerWeb.Layouts, :auth}
  end

  # Public routes
  scope "/", TaskerWeb do
    pipe_through [:browser, :auth]

    scope "/authentication", as: :authentication do
      pipe_through [:auth_layout]

      live "/login", AuthenticationLive.Login
      live "/signup", AuthenticationLive.Signup
    end
  end

  # Protected routes
  scope "/", TaskerWeb do
    pipe_through [:browser, :auth, :require_auth]

    live "/", TaskLive.Index, :index
  end

  # Other scopes may use custom stacks.
  # scope "/api", TaskerWeb do
  #   pipe_through :api
  # end

  # Enable LiveDashboard and Swoosh mailbox preview in development
  if Application.compile_env(:tasker, :dev_routes) do
    # If you want to use the LiveDashboard in production, you should put
    # it behind authentication and allow only admins to access it.
    # If your application does not have an admins-only section yet,
    # you can use Plug.BasicAuth to set up some basic authentication
    # as long as you are also using SSL (which you should anyway).
    import Phoenix.LiveDashboard.Router

    scope "/dev" do
      pipe_through :browser

      live_dashboard "/dashboard", metrics: TaskerWeb.Telemetry
      forward "/mailbox", Plug.Swoosh.MailboxPreview
    end
  end
end
