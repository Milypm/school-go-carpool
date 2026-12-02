class DriverApplication < ApplicationRecord
  belongs_to :user
  
  enum :status, { pending: 0, approved: 1, rejected: 2 }, default: :pending
  
  validates :user_id, presence: true
  
  # Vehicle information validations
  validates :vehicle_make, :vehicle_model, :vehicle_year, :vehicle_color, 
            :license_plate, :seat_capacity, :insurance_provider, 
            :insurance_policy_number, :insurance_expiration_date, presence: true
  validates :vehicle_year, numericality: { 
    only_integer: true, 
    greater_than_or_equal_to: 1990, 
    less_than_or_equal_to: -> { Date.current.year + 1 }
  }
  validates :seat_capacity, numericality: { 
    only_integer: true, 
    greater_than_or_equal_to: 2, 
    less_than_or_equal_to: 8 
  }
  validates :license_plate, uniqueness: { case_sensitive: false }
  
  has_one_attached :personal_id_document
  has_one_attached :driver_license_document
  
  scope :pending, -> { where(status: :pending) }
  scope :approved, -> { where(status: :approved) }
  scope :recent, -> { order(created_at: :desc) }
  
  # Callback: When approved, automatically add driver role to user
  after_update :grant_driver_role, if: :approved?
  
  private
  
  def grant_driver_role
    user.add_role("driver") if saved_change_to_status?(from: "pending", to: "approved")
  end
end
