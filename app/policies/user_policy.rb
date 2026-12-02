class UserPolicy < ApplicationPolicy
  def index?
    user&.admin?
  end

  def show?
    user&.admin? || user == record
  end

  def create?
    true # Allow registration for new users
  end

  def new?
    create?
  end

  def update?
    user&.admin? || user == record
  end

  def edit?
    update?
  end

  def destroy?
    user&.admin?
  end

  def add_driver_role?
    user&.admin?
  end

  def remove_driver_role?
    user&.admin?
  end

  def verify?
    user&.admin?
  end

  def deactivate?
    user&.admin?
  end

  class Scope < ApplicationPolicy::Scope
    def resolve
      if user&.admin?
        scope.all
      else
        scope.where(id: user&.id).active
      end
    end
  end
end
