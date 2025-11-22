class CreateDoctors < ActiveRecord::Migration[8.0]
  def change
    create_table :doctors do |t|
      t.string :name, null: false
      t.string :speciality, null: false

      t.timestamps
    end
  end
end
