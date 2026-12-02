class RiderVerification < ApplicationRecord
  belongs_to :user
  has_many :children, through: :user
  
  enum :status, { pending: 0, approved: 1, rejected: 2 }, default: :pending
  
  validates :user_id, presence: true, uniqueness: true
  validates :parent_name, :parent_phone, :emergency_contact, presence: true
  
  accepts_nested_attributes_for :user
  
  has_one_attached :parent_id_document
  
  scope :pending, -> { where(status: :pending) }
  scope :approved, -> { where(status: :approved) }
  scope :recent, -> { order(created_at: :desc) }
end
