class BookPolicy < ApplicationPolicy
  def index? = true
  def show? = true
  def create? = user.present?
  def update? = user.present? && user.owns?(record)
  def destroy? = update?
end
