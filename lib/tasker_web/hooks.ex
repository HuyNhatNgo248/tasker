defmodule TaskerWeb.Hooks do
  import Phoenix.Component

  def on_mount(:assign_connection, _params, _session, socket) do
    {:cont, assign(socket, :conn, socket.private.connect_info)}
  end
end
