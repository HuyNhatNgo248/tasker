defmodule TaskerWeb.AuthenticationLive.Layout do
  use TaskerWeb, :live_view

  slot :inner_block, required: true

  def layout(assigns) do
    ~H"""
    <div class="min-h-screen bg-background antialiased w-full px-6">
      <div class="py-6">
        <.logo />
      </div>
      <main class="flex items-center justify-center">
        {render_slot(@inner_block)}
      </main>
    </div>
    """
  end
end
