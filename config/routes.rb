require 'sidekiq/web'

Rails.application.routes.draw do
  # Authentication
  get '/login', to: 'auth#login_form', as: 'new_login'  # GET route للصفحة
  post '/signup', to: 'auth#signup'
  post '/login', to: 'auth#login'

  # Posts and Comments
  resources :posts do
    resources :comments, only: [:create, :index]
  end
  resources :comments, only: [:show, :update, :destroy]

  # Tags
  resources :tags, only: [:index, :show, :create, :update]

  # Sidekiq dashboard
  mount Sidekiq::Web => '/sidekiq'
end