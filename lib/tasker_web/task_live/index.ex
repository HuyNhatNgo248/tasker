defmodule TaskerWeb.TaskLive.Index do
  use TaskerWeb, :live_view

  def mount(_params, _session, socket) do
    {:ok, socket}
  end

  def render(assigns) do
    ~H"""
    <div class="mx-auto max-w-7xl px-4 sm:px-6 lg:px-8">
      <h1 class="text-2xl font-semibold">Tasks</h1>
      <div class="mt-4">
        <!-- Task list will go here -->
      </div>
    </div>
    """
  end
end
