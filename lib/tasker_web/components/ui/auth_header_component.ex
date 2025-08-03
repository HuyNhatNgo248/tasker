defmodule TaskerWeb.Components.UI.AuthHeaderComponent do
  use Phoenix.Component
  import TaskerWeb.Components.UI.LogoComponent

  attr :class, :string, default: nil
  attr :title, :string, required: true
  attr :subtitle, :string, required: true

  def auth_header(assigns) do
    ~H"""
    <div class={["text-center", @class]}>
      <.logo class="justify-center mb-8" />
      <h2 class="text-2xl font-bold text-foreground mb-2">{@title}</h2>
      <p class="text-muted-foreground">{@subtitle}</p>
    </div>
    """
  end
end
