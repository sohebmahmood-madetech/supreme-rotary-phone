json.books @books do |book|
  json.extract! book, :id, :title, :genre, :published_on, :pages
  json.slug book.slug
  json.author book.author.name
  json.average_rating book.average_rating
  json.reviews_count book[:reviews_count].to_i
  json.url book_url(book)
end
json.meta do
  json.page @pagy.page
  json.pages @pagy.last
  json.count @pagy.count
end
