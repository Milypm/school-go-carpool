class CreateRiderVerifications < ActiveRecord::Migration[8.0]
  def change
    create_table :rider_verifications do |t|
      t.references :user, null: false, foreign_key: true
      t.string :parent_name
      t.string :parent_phone
      t.string :emergency_contact
      t.string :emergency_contact_phone
      t.text :address
      t.text :additional_notes
      t.integer :status, default: 0
      t.text :admin_notes

      t.timestamps
    end
    
    add_index :rider_verifications, [:user_id, :status]
    add_index :rider_verifications, :user_id, unique: true
  end
end
