require "rails_helper"

RSpec.describe BookPolicy do
  let(:owner) { create(:user) }
  let(:other) { create(:user) }
  let(:book) { create(:book, user: owner) }

  it "lets anyone view" do
    expect(described_class.new(nil, book).show?).to be(true)
  end

  it "only lets signed-in users create" do
    expect(described_class.new(nil, Book.new).create?).to be(false)
    expect(described_class.new(other, Book.new).create?).to be(true)
  end

  it "only lets the owner edit or delete" do
    expect(described_class.new(owner, book).update?).to be(true)
    expect(described_class.new(other, book).update?).to be(false)
    expect(described_class.new(other, book).destroy?).to be(false)
  end
end
