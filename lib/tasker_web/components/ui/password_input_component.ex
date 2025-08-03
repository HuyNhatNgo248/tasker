defmodule TaskerWeb.Components.UI.PasswordInputComponent do
  use Phoenix.LiveComponent
  import TaskerWeb.CoreComponents, only: [icon: 1, input: 1]

  def render(assigns) do
    icon_name = if assigns.show_password, do: "lucid-eye-off", else: "lucid-eye"
    assigns = assign(assigns, icon_name: icon_name)

    ~H"""
    <div class="relative">
      <.input type={(@show_password && "text") || "password"} label={@label} field={@field} />
      <button
        :if={@field.value && @field.value != ""}
        type="button"
        class="absolute right-3 top-[2.3rem] h-7 flex items-center justify-center text-muted-foreground hover:text-foreground transition-colors"
        phx-click="toggle_password"
        phx-target={@myself}
        tabindex="-1"
      >
        <.icon name={@icon_name} class="size-5" />
      </button>
    </div>
    """
  end

  def update(assigns, socket) do
    socket =
      assign(socket,
        show_password: assigns[:show_password] || false,
        field: assigns[:field] || %{},
        label: assigns[:label] || "Password"
      )

    {:ok, socket}
  end

  def handle_event("toggle_password", _params, socket) do
    {:noreply, assign(socket, show_password: !socket.assigns.show_password)}
  end
end
