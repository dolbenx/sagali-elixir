defmodule Sagali.LightningWallet.LightningInterface.LndClient do
  use GenServer
  alias GRPC.Client

  # -------------------------------------------------------------------
  # Client API (Public Functions)
  # -------------------------------------------------------------------

  def start_link(opts) do
    # Note: LND requires TLS and an admin macaroon/cert for auth.
    # The actual GenServer state will hold the LND connection details.
    GenServer.start_link(__MODULE__, opts, name: __MODULE__)
  end

  # Example: Retrieves the current Lightning balance (synchronous)
  def get_balance() do
    GenServer.call(__MODULE__, :get_balance)
  end

  # Example: Generates a new invoice (synchronous)
  def create_invoice(amount_sats, memo) do
    GenServer.call(__MODULE__, {:create_invoice, amount_sats, memo})
  end

  # -------------------------------------------------------------------
  # GenServer Callbacks (Private Implementation)
  # -------------------------------------------------------------------

  @impl true
  def init(_opts) do
    # 1. Load LND connection details (Host, Port, Macaroon, Cert)
    #    You'll need to pass these from your config/config.exs
    state = %{
      host: "localhost:10009", # LND gRPC port
      tls_opts: [],            # Replace with actual TLS certificate path
      metadata: []             # Replace with Macaroon for authentication
    }

    # 2. Start a continuous process to stream incoming payments (asynchronous)
    #    This is where the LiveView real-time magic begins!
    {:ok, state, {:continue, :subscribe_invoices}}
  end

  @impl true
  def handle_continue(:subscribe_invoices, state) do
    # This function opens a streaming RPC call to LND for incoming payments.
    # It will run in the background and send messages back to the GenServer
    # process when a new invoice is settled.
    # NOTE: Actual implementation requires LND's .proto files and generated stubs!

    # A more complete implementation would spawn a separate task for streaming
    # to avoid blocking the GenServer, but this is the conceptual place for it.
    IO.puts("Subscribed to LND invoice stream...")
    {:noreply, state}
  end

  @impl true
  def handle_call(:get_balance, _from, state) do
    # 1. Build the request message using the generated LND stub structs
    # req = Lnd.WalletBalanceRequest.new()
    # 2. Make the synchronous gRPC call
    # {:ok, resp} = Client.call(state.host, Lnd.Lightning, :WalletBalance, req, state.metadata, state.tls_opts)

    # Placeholder success response:
    {:reply, {:ok, 1_000_000}, state}
  end

  @impl true
  def handle_call({:create_invoice, amount_sats, memo}, _from, state) do
    # 1. Build the invoice request message
    # req = Lnd.Invoice.new(value: amount_sats, memo: memo)
    # 2. Make the synchronous gRPC call
    # {:ok, resp} = Client.call(state.host, Lnd.Lightning, :AddInvoice, req, state.metadata, state.tls_opts)

    # Placeholder success response:
    invoice_bolt11 = "lnbc1...exampleinvoice..."
    {:reply, {:ok, invoice_bolt11}, state}
  end

  @impl true
  def handle_info(_msg, state) do
    # This is the crucial callback that receives messages from the
    # LND stream when a payment is received!

    # 1. Process the incoming LND payment message
    # 2. Log it to the Ecto database (Transaction History)
    # 3. Broadcast the update to all LiveViews subscribed to PubSub

    # Example:
    # Phoenix.PubSub.broadcast(LightningWallet.PubSub, "wallet_updates:#{user_id}", :balance_change)

    {:noreply, state}
  end
end
