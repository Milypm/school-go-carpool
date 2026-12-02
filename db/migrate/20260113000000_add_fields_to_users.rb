class AddFieldsToUsers < ActiveRecord::Migration[8.0]
  def change
    add_column :users, :first_name, :string
    add_column :users, :last_name, :string
    add_column :users, :phone, :string
    add_column :users, :avatar, :string
    add_column :users, :active, :boolean, default: true
    add_column :users, :roles, :string, array: true, default: ["rider"]

    add_index :users, :phone, unique: true
  end
end
