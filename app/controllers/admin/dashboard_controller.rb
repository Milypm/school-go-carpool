module Admin
  class DashboardController < BaseController
    def index
      @total_users = User.count
      @admins = User.admins.count
      @drivers = User.drivers.count
      @riders = User.riders.count
      @verified_users = User.verified.count
      @active_users = User.active.count
    end
  end
end
