class DriverApplicationsController < ApplicationController
  before_action :authenticate_user!
  
  def new
    @driver_application = current_user.build_driver_application
  end
  
  def create
    @driver_application = current_user.build_driver_application(driver_application_params)
    
    if @driver_application.save
      redirect_to rider_root_path, notice: "Driver application submitted successfully. Please wait for admin approval."
    else
      render :new, status: :unprocessable_entity
    end
  end
  
  private
  
  def driver_application_params
    params.require(:driver_application).permit(
      :personal_details,
      :personal_id_document,
      :driver_license_document,
      :vehicle_make,
      :vehicle_model,
      :vehicle_year,
      :vehicle_color,
      :license_plate,
      :seat_capacity,
      :insurance_provider,
      :insurance_policy_number,
      :insurance_expiration_date
    )
  end
end
