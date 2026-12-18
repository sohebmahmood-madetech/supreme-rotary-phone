class ReviewPolicy < ApplicationPolicy
  def create? = user.present? && !record.book.reviews.exists?(user_id: user.id)
  def destroy? = user.present? && user.owns?(record)
end
