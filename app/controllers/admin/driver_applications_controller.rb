module Admin
  class DriverApplicationsController < BaseController
    before_action :set_driver_application, only: [:show, :approve, :reject]
    
    def index
      @pending_applications = DriverApplication.pending.recent
      @approved_applications = DriverApplication.approved.recent
    end
    
    def show
    end
    
    def approve
      @driver_application.update(status: :approved)
      redirect_to admin_driver_applications_path, notice: "Driver application approved. Driver role has been granted."
    end
    
    def reject
      @driver_application.update(status: :rejected, admin_notes: params[:admin_notes])
      redirect_to admin_driver_applications_path, alert: "Driver application rejected."
    end
    
    private
    
    def set_driver_application
      @driver_application = DriverApplication.find(params[:id])
    end
  end
end
