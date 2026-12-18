module Api
  module V1
    class BooksController < ApplicationController
      def index
        @q = Book.ransack(title_or_author_name_cont: params[:query])
        @pagy, @books = pagy(:offset, @q.result.with_ratings.includes(:author).order(:title), limit: 10)
      end
    end
  end
end
