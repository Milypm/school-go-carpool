class RiderVerificationsController < ApplicationController
  before_action :authenticate_user!
  before_action :ensure_no_existing_verification, only: [:new, :create]
  
  def new
    @rider_verification = RiderVerification.new(user: current_user)
    @rider_verification.user.children.build # Start with one child form
  end
  
  def create
    @rider_verification = RiderVerification.new(rider_verification_params)
    @rider_verification.user = current_user
    
    if @rider_verification.save
      redirect_to rider_dashboard_path, notice: "Verification submitted successfully! We'll review your information and notify you once approved."
    else
      render :new, status: :unprocessable_entity
    end
  end
  
  private

  def ensure_no_existing_verification
    if current_user.rider_verification.present?
      redirect_to rider_dashboard_path, alert: "You've already submitted a verification request."
    end
  end
  
  def rider_verification_params
    params.require(:rider_verification).permit(
      :parent_name,
      :parent_phone,
      :emergency_contact,
      :emergency_contact_phone,
      :address,
      :additional_notes,
      :parent_id_document,
      user_attributes: [
        :id,
        children_attributes: [:id, :first_name, :last_name, :age, :grade, :school_name, :special_needs, :medical_conditions, :home_address, :_destroy]
      ]
    )
  end
end
