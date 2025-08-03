defmodule TaskerWeb.ErrorHandler do
  import Phoenix.Controller
  import Phoenix.VerifiedRoutes
  import Plug.Conn, only: [halt: 1]

  @router TaskerWeb.Router
  @endpoint TaskerWeb.Endpoint
  @behaviour Guardian.Plug.ErrorHandler

  @impl Guardian.Plug.ErrorHandler
  def auth_error(conn, {_type, _reason}, _opts) do
    conn
    |> put_flash(:error, "You must be logged in to access this page")
    |> redirect(to: ~p"/authentication/login")
    |> halt()
  end
end
