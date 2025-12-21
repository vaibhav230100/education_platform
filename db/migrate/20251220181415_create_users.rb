class CreateUsers < ActiveRecord::Migration[8.0]
  def change
    create_table :users do |t|
      t.string :email, null: false
      t.string :password_digest, null: false
      t.integer :role, null: false, default: 0
      t.integer :school_id, null: true

      t.timestamps
    end

    add_index :users, :email, unique: true
    add_index :users, :school_id
  end
end
