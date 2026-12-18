# Generates a realistic data set with Faker. Safe to re-run.
require "faker"

Faker::Config.random = Random.new(42)

puts "Seeding users…"
users = [ User.find_or_create_by!(email: "reader@example.com") { |u| u.name = "Demo Reader"; u.password = "password123" } ]
users += 9.times.map do |i|
  User.find_or_create_by!(email: "member#{i + 1}@example.com") do |u|
    u.name = Faker::Name.name
    u.password = "password123"
  end
end

if Book.exists?
  puts "Books already present, skipping catalogue."
else
  puts "Seeding authors and books…"
  authors = 25.times.map { Author.create!(name: Faker::Book.unique.author, bio: Faker::Lorem.paragraph(sentence_count: 4)) }

  books = 80.times.map do
    Book.create!(
      title: Faker::Book.unique.title,
      author: authors.sample,
      user: users.sample,
      genre: Book::GENRES.sample,
      published_on: Faker::Date.between(from: 30.years.ago, to: Date.today),
      pages: rand(90..900),
      summary: Faker::Lorem.paragraphs(number: 2).join("\n\n")
    )
  end

  puts "Seeding reviews…"
  books.each do |book|
    users.sample(rand(0..6)).each do |user|
      book.reviews.create!(user:, rating: [ 1, 2, 3, 3, 4, 4, 4, 5, 5 ].sample, body: Faker::Lorem.sentence(word_count: rand(8..30)),
                           created_at: Faker::Time.backward(days: 60))
    end
  end
end

puts "Done: #{User.count} users, #{Author.count} authors, #{Book.count} books, #{Review.count} reviews."
