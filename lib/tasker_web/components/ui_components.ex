defmodule TaskerWeb.UIComponents do
  use Phoenix.Component

  defdelegate logo(assigns), to: TaskerWeb.Components.UI.LogoComponent

  defdelegate auth_header(assigns), to: TaskerWeb.Components.UI.AuthHeaderComponent
end
