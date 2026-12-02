module Admin
  class RiderVerificationsController < BaseController
    before_action :set_rider_verification, only: [:show, :approve, :reject]
    
    def index
      @pending_verifications = RiderVerification.pending.includes(:user, :children).order(created_at: :desc)
      @approved_verifications = RiderVerification.approved.includes(:user, :children).order(updated_at: :desc).limit(10)
    end
    
    def show
      @children = @rider_verification.children
    end
    
    def approve
      if @rider_verification.update(status: :approved)
        redirect_to admin_rider_verifications_path, notice: "Rider verification approved."
      else
        redirect_to admin_rider_verification_path(@rider_verification), alert: "Failed to approve verification."
      end
    end
    
    def reject
      if @rider_verification.update(status: :rejected, admin_notes: params[:admin_notes])
        redirect_to admin_rider_verifications_path, alert: "Rider verification rejected."
      else
        redirect_to admin_rider_verification_path(@rider_verification), alert: "Failed to reject verification."
      end
    end
    
    private
    
    def set_rider_verification
      @rider_verification = RiderVerification.find(params[:id])
    end
  end
end
