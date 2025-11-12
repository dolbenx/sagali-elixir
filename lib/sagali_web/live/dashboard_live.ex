defmodule SagaliWeb.DashboardLive do
  use SagaliWeb, :live_view

  def mount(params, _session, socket) do
    user = Map.get(params, "user", "User")
    {:ok, assign(socket, user: user, balance: "0.00000000 BTC")}
  end

  def render(assigns) do
    ~H"""
    <div class="min-h-screen flex flex-col items-center justify-center bg-base-200">
      <div class="card w-96 bg-base-100 shadow-xl">
        <div class="card-body text-center">
          <h2 class="text-2xl font-bold mb-4">⚡ Welcome, <%= @user %>!</h2>

          <p class="text-gray-500 mb-2">Your Balance</p>
          <p class="text-3xl font-bold text-primary mb-6"><%= @balance %></p>

          <div class="flex gap-4 justify-center">
            <.link navigate={~p"/send"} class="btn btn-outline btn-primary w-32">Send</.link>
            <.link navigate={~p"/receive"} class="btn btn-primary w-32">Receive</.link>
          </div>

          <.link navigate={~p"/"} class="text-xs text-gray-400 mt-6 block">Logout</.link>
        </div>
      </div>
    </div>
    """
  end
end
