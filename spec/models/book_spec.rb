# == Schema Information
#
# Table name: books
#
#  id           :integer          not null, primary key
#  genre        :string
#  pages        :integer
#  published_on :date
#  slug         :string
#  summary      :text
#  title        :string           not null
#  created_at   :datetime         not null
#  updated_at   :datetime         not null
#  author_id    :integer          not null
#  user_id      :integer          not null
#
# Indexes
#
#  index_books_on_author_id  (author_id)
#  index_books_on_genre      (genre)
#  index_books_on_slug       (slug) UNIQUE
#  index_books_on_user_id    (user_id)
#
# Foreign Keys
#
#  author_id  (author_id => authors.id)
#  user_id    (user_id => users.id)
#

require "rails_helper"

RSpec.describe Book, type: :model do
  it "is valid from the factory" do
    expect(build(:book)).to be_valid
  end

  it "requires a title" do
    expect(build(:book, title: "")).not_to be_valid
  end

  it "rejects unknown genres" do
    expect(build(:book, genre: "Cookbook")).not_to be_valid
  end

  it "generates a friendly slug" do
    book = create(:book, title: "The Name of the Wind")
    expect(book.slug).to eq("the-name-of-the-wind")
    expect(Book.friendly.find("the-name-of-the-wind")).to eq(book)
  end

  it "computes the average rating" do
    book = create(:book)
    create(:review, book:, rating: 2)
    create(:review, book:, rating: 5)
    expect(book.average_rating).to eq(3.5)
    expect(Book.with_ratings.find(book.id).average_rating).to eq(3.5)
  end
end
