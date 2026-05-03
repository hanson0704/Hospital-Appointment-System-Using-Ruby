class CreateDoctors < ActiveRecord::Migration[8.1]
  def change
    create_table :doctors do |t|
      t.references :user, null: false, foreign_key: true
      t.string  :specialization, null: false
      t.string  :qualification
      t.integer :experience_years, default: 0
      t.text    :bio
      t.string  :consultation_fee
      t.boolean :available, default: true
      t.string  :available_days,   array: true, default: []
      t.string  :available_from    # e.g. "09:00"
      t.string  :available_to      # e.g. "17:00"
      t.timestamps
    end
  end
end
