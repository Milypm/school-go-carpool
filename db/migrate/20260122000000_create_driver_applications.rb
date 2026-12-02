class CreateDriverApplications < ActiveRecord::Migration[8.0]
  def change
    create_table :driver_applications do |t|
      t.references :user, null: false, foreign_key: true
      t.text :personal_details
      t.integer :status, default: 0
      t.text :admin_notes
      
      # Vehicle information
      t.string :vehicle_make
      t.string :vehicle_model
      t.integer :vehicle_year
      t.string :vehicle_color
      t.string :license_plate
      t.integer :seat_capacity
      
      # Insurance information
      t.string :insurance_provider
      t.string :insurance_policy_number
      t.date :insurance_expiration_date

      t.timestamps
    end
    
    add_index :driver_applications, [:user_id, :status]
  end
end
