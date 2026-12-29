# Permanently deletes the stored notifications. Rolling back recreates an empty
# table.
class DropNotifications < ActiveRecord::Migration[8.1]
  def change
    drop_table :notifications, id: :serial do |t|
      t.integer :recipient_id
      t.integer :actor_id
      t.datetime :read_at
      t.string :action
      t.integer :notifiable_id
      t.string :notifiable_type
      t.timestamps
      t.index :actor_id
      t.index [:notifiable_id, :notifiable_type]
      t.index :recipient_id
    end
  end
end
