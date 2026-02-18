Rails.application.routes.draw do
  devise_for :users, controllers: {
    omniauth_callbacks: "users/omniauth_callbacks"
  }

  root "posts#index"

  resources :posts
  resources :contacts, only: [ :index, :create, :destroy ]
  resources :users, only: [ :index ]

  resources :conversations do
    collection do
      post :create_group
    end

    resources :messages, only: [ :create ]
  end

  get "up" => "rails/health#show", as: :rails_health_check
end
