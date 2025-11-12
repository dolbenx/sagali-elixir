defmodule Sagali.Repo.Migrations.CreateWallets do
   use Ecto.Migration

  def change do
    create table(:wallets) do
      add :user_id, :string, null: false
      add :name, :string, null: false
      add :descriptor, :text
      add :addresses, {:array, :string}, default: []
      add :balance_sats, :bigint, default: 0

      timestamps()
    end

    create index(:wallets, [:user_id])
  end
end
