json.genres do
  json.labels @genres.map(&:first)
  json.data @genres.map(&:last)
end
json.ratings do
  json.labels @ratings.keys.map { |r| "#{r}★" }
  json.data @ratings.values
end
json.per_year do
  json.labels @per_year.keys
  json.data @per_year.values
end
