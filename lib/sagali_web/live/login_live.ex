defmodule SagaliWeb.LoginLive do
  use SagaliWeb, :live_view

  def mount(_params, _session, socket) do
    {:ok, assign(socket, form: %{"username" => ""})}
  end

  def render(assigns) do
    ~H"""
    <div class="min-h-screen flex flex-col items-center justify-center bg-base-200">
      <div class="card w-96 bg-base-100 shadow-xl">
        <div class="card-body">
          <h1 class="text-3xl font-bold text-center text-primary mb-2">⚡ Sagali Wallet</h1>
          <p class="text-center text-sm text-gray-500 mb-6">
            Login to access your Bitcoin & Lightning wallet
          </p>

          <.form for={@form} phx-submit="login" class="flex flex-col gap-3">
            <input
              type="text"
              name="username"
              value={@form["username"]}
              placeholder="Enter your username"
              class="input input-bordered w-full"
              required
            />

            <button type="submit" class="btn btn-primary w-full">
              Login
            </button>
          </.form>

          <p class="text-center text-xs text-gray-400 mt-4">
            Don’t have a wallet? <a href="/create" class="link link-primary">Create one</a>
          </p>
        </div>
      </div>
    </div>
    """
  end

  def handle_event("login", %{"username" => username}, socket) do
    {:noreply, push_navigate(socket, to: ~p"/dashboard?user=#{username}")}
  end
end
