class CreateEnrollments < ActiveRecord::Migration[8.0]
  def change
    create_table :enrollments do |t|
      t.references :batch, null: false, foreign_key: true, index: true
      t.references :student, null: false, foreign_key: { to_table: :users }, index: true
      t.integer :status, null: false, default: 0

      t.timestamps
    end

    add_index :enrollments, [ :batch_id, :student_id ], unique: true
  end
end
