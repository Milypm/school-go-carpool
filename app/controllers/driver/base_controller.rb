module Driver
  class BaseController < ApplicationController
    before_action :authorize_driver!

    private

    def authorize_driver!
      authorize_role!(:driver)
    end
  end
end
