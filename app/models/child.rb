class Child < ApplicationRecord
  belongs_to :user
  
  validates :first_name, :last_name, :grade, presence: true
  validates :age, numericality: { only_integer: true, greater_than: 0, less_than: 18 }, allow_nil: true
  
  def full_name
    "#{first_name} #{last_name}".strip
  end
end
