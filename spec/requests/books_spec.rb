require "rails_helper"

RSpec.describe "Books", type: :request do
  let(:user) { create(:user) }
  let!(:book) { create(:book, title: "Dune", user:) }

  it "renders the dashboard" do
    create(:review, book:)
    get root_path
    expect(response).to have_http_status(:ok)
    expect(response.body).to include("Dashboard", "Dune")
  end

  it "lists and filters books" do
    create(:book, title: "Emma")
    get books_path, params: { q: { title_or_author_name_cont: "dun" } }
    expect(response.body).to include("Dune")
    expect(response.body).not_to include("Emma")
  end

  it "paginates" do
    create_list(:book, 13)
    get books_path
    expect(response.body).to include('class="pagy series-nav"')
  end

  it "shows a book by slug" do
    get book_path("dune")
    expect(response).to have_http_status(:ok)
  end

  it "redirects guests away from new" do
    get new_book_path
    expect(response).to redirect_to(new_user_session_path)
  end

  it "lets a signed-in user add a book and review it" do
    sign_in user
    post books_path, params: { book: { title: "Middlemarch", author_id: book.author_id, genre: "Fiction" } }
    created = Book.find_by!(title: "Middlemarch")
    expect(response).to redirect_to(book_path(created))

    post book_reviews_path(created), params: { review: { rating: 5, body: "Wonderful" } }
    expect(created.reviews.count).to eq(1)
  end

  it "stops other users from deleting a book" do
    sign_in create(:user)
    expect { delete book_path(book) }.not_to change(Book, :count)
  end
end
