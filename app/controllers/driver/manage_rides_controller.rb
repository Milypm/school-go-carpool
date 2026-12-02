module Driver
  class ManageRidesController < BaseController
    def index
      @user = current_user
    end
  end
end
