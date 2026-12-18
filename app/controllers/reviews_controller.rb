class ReviewsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_book

  def create
    @review = @book.reviews.build(params.expect(review: %i[rating body]).merge(user: current_user))
    authorize @review
    if @review.save
      redirect_to @book, notice: "Thanks for your review!"
    else
      redirect_to @book, alert: @review.errors.full_messages.to_sentence
    end
  end

  def destroy
    @review = @book.reviews.find(params[:id])
    authorize @review
    @review.destroy!
    redirect_to @book, notice: "Review removed.", status: :see_other
  end

  private

  def set_book
    @book = Book.friendly.find(params[:book_id])
  end
end
