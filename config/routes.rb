Rails.application.routes.draw do
  # get "profiles/index"
  # get "profiles/new"
  # get "profiles/create"
  # get "profiles/show"
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  resources :profiles, only: [:index, :new, :create, :show, :edit, :update]
  root "profiles#index"
  get "up" => "rails/health#show", as: :rails_health_check

  # Defines the root path route ("/")
  # root "posts#index"
end
