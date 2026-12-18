class AuthorPolicy < ApplicationPolicy
  def index? = true
  def show? = true
  def create? = user.present?
  def update? = user.present?
  def destroy? = user.present? && record.books.none?
end
