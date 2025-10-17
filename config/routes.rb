Rails.application.routes.draw do
  root 'tweets#index'

  resources :users, only: [:index, :new, :create]
  resources :tweets, only: [:index, :create]
  resources :likes, only: [:create, :destroy]
  # config/routes.rb
  resources :profiles, only: [:new, :create, :edit, :update]
  resources :profiles


  get 'login', to: 'sessions#new'
  post 'login', to: 'sessions#create'
  get 'logout', to: 'sessions#destroy'
  
end
