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

FactoryBot.define do
  factory :author do
    sequence(:name) { |n| "#{Faker::Book.author} #{n}" }
    bio { Faker::Lorem.paragraph }
  end
end
