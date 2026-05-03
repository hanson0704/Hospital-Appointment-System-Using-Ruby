class CreateAppointments < ActiveRecord::Migration[8.1]
  def change
    create_table :appointments do |t|
      t.references :doctor,  null: false, foreign_key: true
      t.references :patient, null: false, foreign_key: true
      t.datetime   :appointment_date, null: false
      t.integer    :status, default: 0      # pending, confirmed, cancelled, completed
      t.text       :reason
      t.text       :notes
      t.string     :token                    # unique booking token
      t.timestamps
    end

    add_index :appointments, :token, unique: true
    add_index :appointments, [:doctor_id, :appointment_date]
  end
end
