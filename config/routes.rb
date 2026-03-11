Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  root "flights#index"

  resources :flights, only: [:index]

  resources :bookings, only: [:index, :create]
  get "bookings/new", to: "bookings#new", as: :new_booking

  get "signup", to: "registrations#new"
  post "signup", to: "registrations#create"
  get "login", to: "sessions#new"
  post "login", to: "sessions#create"
  delete "logout", to: "sessions#destroy"

  resource :billing, only: [:show] do
    post :checkout
    get :success
    get :cancel
  end

  namespace :admin do
    root "flights#index"
    resources :flights, except: [:show]
    resources :airports, except: [:show]
    resources :airplanes, except: [:show]
    resources :companies, except: [:show]
  end

  namespace :api do
    namespace :v1 do
      resources :airports
      resources :companies
      resources :airplanes
      resources :customers
      resources :users
      resources :flights
      resources :bookings
    end
  end
end
