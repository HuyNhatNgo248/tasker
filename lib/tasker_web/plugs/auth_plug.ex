defmodule TaskerWeb.Plugs.AuthPlug do
  import Plug.Conn
  import Phoenix.VerifiedRoutes

  @router TaskerWeb.Router
  @endpoint TaskerWeb.Endpoint

  def init(opts), do: opts

  def call(conn, _opts) do
    conn = fetch_cookies(conn)
    token = conn.cookies["guardian_default_token"]

    case token do
      nil ->
        conn
        |> Phoenix.Controller.redirect(to: ~p"/authentication/login")
        |> halt()

      token ->
        case Tasker.Guardian.decode_and_verify(token) do
          {:ok, claims} ->
            case Tasker.Guardian.resource_from_claims(claims) do
              {:ok, user} ->
                conn
                |> assign(:current_user, user)

              _error ->
                handle_auth_error(conn)
            end

          _error ->
            handle_auth_error(conn)
        end
    end
  end

  defp handle_auth_error(conn) do
    conn
    |> delete_resp_cookie("guardian_default_token")
    |> Phoenix.Controller.redirect(to: ~p"/authentication/login")
    |> halt()
  end
end
