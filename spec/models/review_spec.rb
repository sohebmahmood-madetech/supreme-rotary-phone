# == Schema Information
#
# Table name: reviews
#
#  id         :integer          not null, primary key
#  body       :text
#  rating     :integer          not null
#  created_at :datetime         not null
#  updated_at :datetime         not null
#  book_id    :integer          not null
#  user_id    :integer          not null
#
# Indexes
#
#  index_reviews_on_book_id              (book_id)
#  index_reviews_on_book_id_and_user_id  (book_id,user_id) UNIQUE
#  index_reviews_on_user_id              (user_id)
#
# Foreign Keys
#
#  book_id  (book_id => books.id)
#  user_id  (user_id => users.id)
#

require "rails_helper"

RSpec.describe Review, type: :model do
  it "only allows ratings from 1 to 5" do
    expect(build(:review, rating: 0)).not_to be_valid
    expect(build(:review, rating: 6)).not_to be_valid
    expect(build(:review, rating: 4)).to be_valid
  end

  it "allows one review per user per book" do
    review = create(:review)
    duplicate = build(:review, book: review.book, user: review.user)
    expect(duplicate).not_to be_valid
  end
end
