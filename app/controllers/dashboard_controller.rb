class DashboardController < ApplicationController
  def index
    @stats = {
      books: Book.count,
      authors: Author.count,
      reviews: Review.count,
      average_rating: Review.average(:rating)&.to_f&.round(2)
    }
    @top_books = Book.with_ratings.having("COUNT(reviews.id) > 0").order("avg_rating DESC, reviews_count DESC").limit(5)
    @recent_reviews = Review.includes(:user, book: :author).order(created_at: :desc).limit(5)
  end
end
