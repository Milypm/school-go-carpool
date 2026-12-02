module Rider
  class BaseController < ApplicationController
    before_action :authorize_rider!
    before_action :check_verification_status, except: [:index]

    private

    def authorize_rider!
      authorize_role!(:rider)
    end
    
    def check_verification_status
      return if current_user.verified?
      
      # Redirect to verification form if not submitted yet
      if current_user.rider_verification.nil?
        redirect_to new_rider_verification_path, alert: "Please complete your verification to access rider features."
      else
        # Already submitted, show status on dashboard
        redirect_to rider_root_path, alert: "Your verification is #{current_user.rider_verification.status}. Please wait for admin approval."
      end
    end
  end
end
