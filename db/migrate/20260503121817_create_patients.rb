class CreatePatients < ActiveRecord::Migration[8.1]
  def change
    create_table :patients do |t|
      t.references :user, null: false, foreign_key: true
      t.date    :date_of_birth
      t.string  :gender
      t.text    :medical_history
      t.string  :blood_group
      t.text    :allergies
      t.string  :emergency_contact_name
      t.string  :emergency_contact_phone
      t.timestamps
    end
  end
end
