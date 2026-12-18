class AuthorsController < ApplicationController
  before_action :authenticate_user!, except: %i[index show]

  def index
    authorize Author
    @q = Author.ransack(params[:q])
    @q.sorts = "name asc" if @q.sorts.empty?
    @pagy, @authors = pagy(:offset, @q.result.left_joins(:books).select("authors.*, COUNT(books.id) AS books_count").group("authors.id"), limit: 20)
  end

  def show
    @author = Author.friendly.find(params[:id])
    authorize @author
    @books = @author.books.with_ratings.order(published_on: :desc)
  end

  def new
    @author = Author.new
    authorize @author
  end

  def create
    @author = Author.new(params.expect(author: %i[name bio]))
    authorize @author
    if @author.save
      redirect_to @author, notice: "Author added."
    else
      render :new, status: :unprocessable_content
    end
  end
end
