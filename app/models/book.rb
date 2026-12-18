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
class Book < ApplicationRecord
  GENRES = %w[Fantasy Fiction History Mystery Poetry Romance Science Thriller Biography Horror].freeze

  extend FriendlyId
  friendly_id :title, use: %i[slugged history]

  belongs_to :author
  belongs_to :user
  has_many :reviews, dependent: :destroy

  validates :title, presence: true
  validates :genre, inclusion: { in: GENRES }, allow_blank: true
  validates :pages, numericality: { only_integer: true, greater_than: 0 }, allow_nil: true

  scope :with_ratings, lambda {
    left_joins(:reviews)
      .select("books.*, AVG(reviews.rating) AS avg_rating, COUNT(reviews.id) AS reviews_count")
      .group("books.id")
  }

  def average_rating
    value = has_attribute?(:avg_rating) ? self[:avg_rating] : reviews.average(:rating)
    value&.to_f&.round(1)
  end

  def self.ransackable_attributes(_auth = nil) = %w[title genre published_on pages]
  def self.ransackable_associations(_auth = nil) = %w[author]
end
