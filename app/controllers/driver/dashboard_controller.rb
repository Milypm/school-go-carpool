module Driver
  class DashboardController < BaseController
    def index
      @user = current_user
    end
  end
end
