class User < ApplicationRecord
  include Pundit::Authorization

  # Devise modules
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable,
         :omniauthable, omniauth_providers: %i[google_oauth2]

  # Uncomment to prevent deactivated users from logging in
  # def active_for_authentication?
  #   super && active?
  # end

  # def inactive_message
  #   active? ? super : :account_deactivated
  # end

  # Validations
  validates :email, presence: true, uniqueness: true
  validates :first_name, :last_name, presence: true
  validates :phone, uniqueness: true, allow_nil: true, format: { with: /\A[\d\s\-\+\(\)]+\z/, message: "is invalid" }
  validate :roles_valid
  
  ROLES = %w(admin rider driver).freeze

  # Associations
  has_one :driver_application, dependent: :destroy
  has_one :rider_verification, dependent: :destroy
  has_many :children, dependent: :destroy
  accepts_nested_attributes_for :children, allow_destroy: true, reject_if: :all_blank
  # has_many :rides_as_driver, class_name: 'Ride', foreign_key: 'driver_id'
  # has_many :rides_as_rider, class_name: 'Ride', foreign_key: 'rider_id'
  # has_many :ratings, as: :rateable
  # has_one_attached :avatar

  # Scopes
  scope :active, -> { where(active: true) }
  scope :verified, -> { 
    joins(:rider_verification).where(rider_verifications: { status: :approved })
  }
  scope :by_role, ->(role) { where("? = ANY(roles)", role) }
  scope :admins, -> { where("'admin' = ANY(roles)") }
  scope :drivers, -> { where("'driver' = ANY(roles)") }
  scope :riders, -> { where("'rider' = ANY(roles)") }

  # Callbacks
  before_create :set_default_roles

  # Methods
  def full_name
    "#{first_name} #{last_name}".strip
  end

  def has_role?(role)
    roles.include?(role.to_s)
  end

  def add_role(role)
    role_str = role.to_s
    return if admin? || has_role?(role_str)

    update(roles: (roles + [role_str]).uniq)
  end

  def remove_role(role)
    update(roles: roles - [role.to_s]) if has_role?(role)
  end

  def admin?
    has_role?("admin")
  end

  def driver?
    has_role?("driver")
  end

  def rider?
    has_role?("rider")
  end

  def verified?
    rider_verification&.approved?
  end

  def verification_pending?
    rider_verification&.pending? || rider_verification.nil?
  end

  def self.from_omniauth(access_token)
    data = access_token.info
    user = User.find_or_create_by(provider: access_token.provider, uid: access_token.uid)

    user.update(
      email: data['email'],
      first_name: data['first_name'] || data['name']&.split(' ')&.first || 'User',
      last_name: data['last_name'] || data['name']&.split(' ')&.last || '',
      password: Devise.friendly_token[0, 20]
    )

    user
  end

  private

  def set_default_roles
    self.roles = ["rider"] if roles.blank?
  end

  def roles_valid
    return if roles.blank?
    
    invalid_roles = roles - ROLES
    errors.add(:roles, "contains invalid roles: #{invalid_roles.join(', ')}") if invalid_roles.any?
    
    # Admin cannot have other roles
    if roles.include?("admin") && roles.size > 1
      errors.add(:roles, "admin role cannot coexist with other roles")
    end
  end
end
