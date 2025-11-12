defmodule Sagali.Repo.Migrations.CreateLightningPayments do
  use Ecto.Migration

  def change do
  create table(:lightning_payments) do
    add :payment_hash, :string, null: false
    add :payment_request, :string
    add :amount_sats, :integer
    add :status, :string
    add :fee_sats, :integer
    add :wallet_id, references(:wallets, on_delete: :delete_all), null: false

    timestamps()
  end

  create unique_index(:lightning_payments, [:payment_hash])
end
end
