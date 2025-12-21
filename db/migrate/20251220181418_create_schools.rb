class CreateSchools < ActiveRecord::Migration[8.0]
  def change
    create_table :schools do |t|
      t.string :name, null: false
      t.text :address
      t.string :phone
      t.string :email

      t.timestamps
    end

    add_index :schools, :name
  end
end
