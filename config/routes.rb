Rails.application.routes.draw do
  devise_for :users

  resources :books do
    resources :reviews, only: %i[create destroy]
  end
  resources :authors, only: %i[index show new create]

  namespace :api, defaults: { format: :json } do
    namespace :v1 do
      resources :books, only: :index
      resource :stats, only: :show
    end
  end

  get "up" => "rails/health#show", as: :rails_health_check

  root "dashboard#index"
end
