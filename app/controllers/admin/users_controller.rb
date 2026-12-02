module Admin
  class UsersController < BaseController
    before_action :set_user, only: [:show, :edit, :update, :destroy, :deactivate, :add_driver_role, :remove_driver_role]

    def index
      @users = policy_scope(User)
      # @users = @users.by_role(params[:user => [:roles]]) if params[:roles].present?
    end

    def show
    end

    def edit
    end

    def update
      if @user.update(user_params)
        redirect_to admin_user_path(@user), notice: "User updated successfully."
      else
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      @user.destroy
      redirect_to admin_users_path, notice: "User deleted successfully."
    end

    # Removed verify action - now handled through rider_verifications

    def deactivate
      authorize @user, :deactivate?
      @user.update(active: false)
      redirect_to admin_user_path(@user), notice: "User deactivated successfully."
    end

    def add_driver_role
      authorize @user, :add_driver_role?
      @user.add_role("driver")
      redirect_to admin_user_path(@user), notice: "Driver role added."
    end

    def remove_driver_role
      authorize @user, :remove_driver_role?
      @user.remove_role("driver")
      redirect_to admin_user_path(@user), notice: "Driver role removed."
    end

    private

    def set_user
      @user = User.find(params[:id])
    end

    def user_params
      params.require(:user).permit(:first_name, :last_name, :phone, :verified, :active, roles: [])
    end
  end
end
