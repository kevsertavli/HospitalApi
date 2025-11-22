class CreatePatients < ActiveRecord::Migration[8.0]
  def change
    create_table :patients do |t|
      t.string :name, null: false
      t.string :phone
      t.date :birthdate
      t.string :email

      t.timestamps
    end
  end
end
