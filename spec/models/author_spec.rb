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

require "rails_helper"

RSpec.describe Author, type: :model do
  it "requires a unique name, ignoring case" do
    create(:author, name: "Ursula Le Guin")
    expect(build(:author, name: "ursula le guin")).not_to be_valid
  end

  it "cannot be deleted while it has books" do
    author = create(:book).author
    expect(author.destroy).to be(false)
  end
end
