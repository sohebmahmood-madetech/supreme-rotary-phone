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

FactoryBot.define do
  factory :book do
    sequence(:title) { |n| "#{Faker::Book.title} #{n}" }
    author
    user
    genre { Book::GENRES.sample }
    published_on { Faker::Date.backward(days: 3650) }
    pages { rand(100..600) }
    summary { Faker::Lorem.paragraph }
  end
end
