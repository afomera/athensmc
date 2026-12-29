# Permanently deletes the stored server details, including RCON passwords and
# SSH keys. Rolling back recreates an empty table.
class DropServers < ActiveRecord::Migration[8.1]
  def change
    drop_table :servers do |t|
      t.string :name
      t.string :ip
      t.string :game_port
      t.string :integer
      t.integer :rcon_port
      t.integer :query_port
      t.string :rcon_password
      t.timestamps
      t.string :ssh_username
      t.text :ssh_public_key
      t.text :encrypted_ssh_private_key
      t.string :encrypted_ssh_private_key_iv
      t.string :directory
    end
  end
end
