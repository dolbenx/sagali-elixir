defmodule Sagali.Repo.Migrations.CreateLightningInvoices do
  use Ecto.Migration

  def change do
  create table(:lightning_invoices) do
    add :r_hash, :string, null: false
    add :payment_request, :string
    add :amount_sats, :integer
    add :settled, :boolean, default: false
    add :settle_date, :utc_datetime
    add :wallet_id, references(:wallets, on_delete: :delete_all), null: false

    timestamps()
  end

  create unique_index(:lightning_invoices, [:r_hash])
end
end
