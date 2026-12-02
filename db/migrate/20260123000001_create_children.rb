class CreateChildren < ActiveRecord::Migration[8.0]
  def change
    create_table :children do |t|
      t.references :user, null: false, foreign_key: true
      t.string :first_name
      t.string :last_name
      t.integer :age
      t.string :grade
      t.string :school_name
      t.text :special_needs
      t.text :medical_conditions
      t.text :home_address

      t.timestamps
    end
    
    add_index :children, [:user_id, :created_at]
  end
end
