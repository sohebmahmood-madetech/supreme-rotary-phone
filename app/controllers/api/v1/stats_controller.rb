module Api
  module V1
    class StatsController < ApplicationController
      def show
        @genres = Book.where.not(genre: [ nil, "" ]).group(:genre).count.sort_by { |_, n| -n }
        @ratings = (1..5).index_with { 0 }.merge(Review.group(:rating).count)
        @per_year = Book.where.not(published_on: nil).group("strftime('%Y', published_on)").order(Arel.sql("1")).count
      end
    end
  end
end
