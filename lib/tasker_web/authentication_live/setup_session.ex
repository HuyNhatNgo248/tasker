defmodule TaskerWeb.AuthenticationLive.SetupSession do
  import Phoenix.Component
  alias Tasker.Guardian

  def on_mount(:default, _params, session, socket) do
    case session do
      %{"guardian_default_token" => token} ->
        {:cont,
         socket
         |> assign(:user_token, token)
         |> assign(:current_user, Guardian.resource_from_token(token))}

      _ ->
        {:cont, assign(socket, user_token: nil, current_user: nil)}
    end
  end
end
