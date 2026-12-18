class BooksController < ApplicationController
  before_action :authenticate_user!, except: %i[index show]
  before_action :set_book, only: %i[show edit update destroy]

  def index
    authorize Book
    @q = Book.ransack(params[:q])
    @q.sorts = "title asc" if @q.sorts.empty?
    @pagy, @books = pagy(:offset, @q.result.with_ratings.includes(:author), limit: 12)
  end

  def show
    authorize @book
    @reviews = @book.reviews.includes(:user).order(created_at: :desc)
    @review = @book.reviews.build if user_signed_in?
  end

  def new
    @book = current_user.books.build
    authorize @book
  end

  def create
    @book = current_user.books.build(book_params)
    authorize @book
    if @book.save
      redirect_to @book, notice: "Book added."
    else
      render :new, status: :unprocessable_content
    end
  end

  def edit
    authorize @book
  end

  def update
    authorize @book
    if @book.update(book_params)
      redirect_to @book, notice: "Book updated."
    else
      render :edit, status: :unprocessable_content
    end
  end

  def destroy
    authorize @book
    @book.destroy!
    redirect_to books_path, notice: "Book deleted.", status: :see_other
  end

  private

  def set_book
    @book = Book.friendly.find(params[:id])
  end

  def book_params
    params.expect(book: %i[title author_id genre published_on pages summary])
  end
end
