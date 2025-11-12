defmodule Sagali.Repo.Migrations.CreateTransactions do
  use Ecto.Migration

  def change do
    create table(:transactions) do
      add :txid, :string, null: false
      add :wallet_id, references(:wallets, on_delete: :delete_all), null: false
      add :amount_sats, :bigint
      add :confirmed, :boolean, default: false
      add :block_height, :integer
      add :timestamp, :utc_datetime

      timestamps()
    end

    create index(:transactions, [:wallet_id])
    create unique_index(:transactions, [:txid, :wallet_id])
  end
end
