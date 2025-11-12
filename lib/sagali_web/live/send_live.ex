defmodule SagaliWeb.SendLive do
  use SagaliWeb, :live_view

  def mount(_params, _session, socket) do
    {:ok, assign(socket, form: %{"amount" => "", "invoice" => ""})}
  end

  def render(assigns) do
    ~H"""
    <div class="min-h-screen flex flex-col items-center justify-center bg-base-200">
      <div class="card w-96 bg-base-100 shadow-xl">
        <div class="card-body">
          <h2 class="text-2xl font-bold text-center text-primary mb-4">⚡ Send Payment</h2>

          <.form for={@form} phx-submit="send_payment" class="flex flex-col gap-3">
            <input
              type="text"
              name="invoice"
              value={@form["invoice"]}
              placeholder="Paste Lightning Invoice"
              class="input input-bordered w-full"
              required
            />

            <input
              type="number"
              name="amount"
              value={@form["amount"]}
              placeholder="Amount (sats)"
              class="input input-bordered w-full"
              required
            />

            <button type="submit" class="btn btn-primary w-full">Send</button>
          </.form>

          <.link navigate={~p"/dashboard"} class="link link-secondary mt-4 block text-center">
            ← Back to Dashboard
          </.link>
        </div>
      </div>
    </div>
    """
  end

  def handle_event("send_payment", params, socket) do
    IO.inspect(params, label: "Sending Payment")
    {:noreply, socket |> put_flash(:info, "Payment sent successfully! (UI mock)")}
  end
end
