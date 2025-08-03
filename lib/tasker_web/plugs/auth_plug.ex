defmodule TaskerWeb.Plugs.AuthPlug do
  import Plug.Conn
  import Phoenix.VerifiedRoutes
  alias Tasker.Guardian

  @router TaskerWeb.Router
  @endpoint TaskerWeb.Endpoint

  def init(opts), do: opts

  def call(conn, _opts) do
    case Guardian.Plug.current_resource(conn) do
      nil ->
        conn
        |> Phoenix.Controller.put_flash(:error, "Please log in to access this page")
        |> Phoenix.Controller.redirect(to: ~p"/authentication/login")
        |> halt()

      _user ->
        conn
    end
  end
end
