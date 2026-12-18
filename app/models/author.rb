# == Schema Information
#
# Table name: authors
#
#  id         :integer          not null, primary key
#  bio        :text
#  name       :string           not null
#  slug       :string
#  created_at :datetime         not null
#  updated_at :datetime         not null
#
# Indexes
#
#  index_authors_on_name  (name)
#  index_authors_on_slug  (slug) UNIQUE
#
class Author < ApplicationRecord
  extend FriendlyId
  friendly_id :name, use: %i[slugged history]

  has_many :books, dependent: :restrict_with_error

  validates :name, presence: true, uniqueness: { case_sensitive: false }

  def self.ransackable_attributes(_auth = nil) = %w[name]
  def self.ransackable_associations(_auth = nil) = %w[books]
end
