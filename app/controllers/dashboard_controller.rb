class DashboardController < ApplicationController
  before_action :authenticate_user!

  def index
    # Admins always go to admin dashboard
    return redirect_to admin_root_path if current_user.admin?
    
    # Check if user needs to complete verification (new users without verification)
    if current_user.rider_verification.nil?
      return redirect_to new_rider_verification_path, notice: "Welcome! Please complete your verification to start booking rides."
    end
    
    # Default to rider dashboard
    redirect_to rider_root_path
  end

  def set_role
    role = params[:role]&.to_sym
    current_role = session[:selected_role]&.to_sym || current_user.roles.first&.to_sym
    
    # Validate role is valid and user has it
    if role.in?(%i[rider driver]) && current_user.send("#{role}?")
      # Only switch if the role is different from current
      if role != current_role
        session[:selected_role] = role.to_s
        redirect_to (role == :driver ? driver_root_path : rider_root_path)
      else
        redirect_to (role == :driver ? driver_root_path : rider_root_path)
      end
    else
      redirect_to root_path, alert: "Invalid role selection"
    end
  end
end
