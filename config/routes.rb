# Run localhost.run => ssh -R 80:localhost:3000 ssh.localhost.run
Rails.application.routes.draw do
  # Email preview in development
  mount LetterOpenerWeb::Engine, at: "/letter_opener" if Rails.env.development?

  devise_for :users, controllers: { 
    sessions: 'users/sessions',
    registrations: 'users/registrations',
    omniauth_callbacks: 'users/omniauth_callbacks'
  }

  # Root route
  root "dashboard#index"
  
  # Role switching for users with multiple roles
  post "set_role", to: "dashboard#set_role", as: :set_role
  
  # Driver applications
  resources :driver_applications, only: [:new, :create]
  
  # Rider verifications
  resources :rider_verifications, only: [:new, :create]

  # Admin namespace
  namespace :admin do
    root "dashboard#index"
    resources :users do
      member do
        patch :deactivate
        patch :add_driver_role
        patch :remove_driver_role
      end
    end
    resources :driver_applications, only: [:index, :show] do
      member do
        patch :approve
        patch :reject
      end
    end
    resources :rider_verifications, only: [:index, :show] do
      member do
        patch :approve
        patch :reject
      end
    end
  end

  # Driver routes
  namespace :driver do
    root "dashboard#index"
    resources :manage_rides
    resources :vehicle_locations
  end

  # Rider routes
  namespace :rider do
    root "dashboard#index"
    resources :rides, only: [:index, :show]
    resources :bookings, only: [:create, :destroy]
  end

  # Health check
  get "up" => "rails/health#show", as: :rails_health_check

  # PWA
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
end
