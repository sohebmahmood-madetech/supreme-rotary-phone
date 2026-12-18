require "rails_helper"

RSpec.describe "API", type: :request do
  before do
    create(:review, book: create(:book, title: "Persuasion", genre: "Romance"), rating: 4)
    create(:book, title: "Dracula", genre: "Horror")
  end

  it "searches books as JSON" do
    get api_v1_books_path, params: { query: "pers" }
    json = response.parsed_body
    expect(json["books"].pluck("title")).to eq([ "Persuasion" ])
    expect(json["books"].first["average_rating"]).to eq(4.0)
    expect(json["meta"]["count"]).to eq(1)
  end

  it "returns chart statistics" do
    get api_v1_stats_path
    json = response.parsed_body
    expect(json["genres"]["labels"]).to contain_exactly("Romance", "Horror")
    expect(json["ratings"]["data"]).to eq([ 0, 0, 0, 1, 0 ])
  end
end
