defmodule TaskerWeb.Components.UI.LogoComponent do
  use Phoenix.Component

  attr :class, :string, default: nil
  import TaskerWeb.CoreComponents, only: [icon: 1]

  def logo(assigns) do
    ~H"""
    <div class={["flex items-center gap-2", @class]}>
      <.icon name="lucid-circle-check-big" class="size-6 text-primary" />
      <span class="text-xl font-bold tracking-tight text-foreground">Tasker</span>
    </div>
    """
  end
end
