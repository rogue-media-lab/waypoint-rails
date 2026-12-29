# frozen_string_literal: true

class DeviseCreateUsers < ActiveRecord::Migration[8.1]
  def change
    create_table :users do |t|
      ## Database authenticatable
      t.string :email,              null: false, default: ""
      t.string :encrypted_password, null: false, default: ""

      ## Rememberable
      t.datetime :remember_created_at

      ## Trackable
      t.integer  :sign_in_count, default: 0, null: false
      t.datetime :current_sign_in_at
      t.string   :current_sign_in_ip
      t.datetime :last_sign_in_at
      t.string   :last_sign_in_ip

      ## Roles: admin manages users; tech is the default shop-floor account
      t.string :role, null: false, default: "tech"

      t.timestamps null: false
    end

    add_index :users, :email, unique: true
  end
end
