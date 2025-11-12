defmodule SagaliWeb.ReceiveLive do
  use SagaliWeb, :live_view

  def mount(_params, _session, socket) do
    {:ok, assign(socket, form: %{"amount" => ""}, invoice: nil)}
  end

  def render(assigns) do
    ~H"""
    <div class="min-h-screen flex flex-col items-center justify-center bg-base-200">
      <div class="card w-96 bg-base-100 shadow-xl">
        <div class="card-body text-center">
          <h2 class="text-2xl font-bold text-primary mb-4">⚡ Receive Payment</h2>

          <.form for={@form} phx-submit="generate_invoice" class="flex flex-col gap-3">
            <input
              type="number"
              name="amount"
              value={@form["amount"]}
              placeholder="Amount (sats)"
              class="input input-bordered w-full"
              required
            />

            <button type="submit" class="btn btn-primary w-full">Generate Invoice</button>
          </.form>

          <%= if @invoice do %>
            <div class="mt-6">
              <p class="text-sm text-gray-500 mb-2">Your Lightning Invoice:</p>
              <textarea class="textarea textarea-bordered w-full" readonly><%= @invoice %></textarea>
            </div>
          <% end %>

          <.link navigate={~p"/dashboard"} class="link link-secondary mt-4 block">
            ← Back to Dashboard
          </.link>
        </div>
      </div>
    </div>
    """
  end

  def handle_event("generate_invoice", %{"amount" => amount}, socket) do
    fake_invoice = "lnbc#{amount}1234567890abcdef"
    {:noreply, assign(socket, invoice: fake_invoice)}
  end
end
