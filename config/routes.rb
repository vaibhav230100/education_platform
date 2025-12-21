Rails.application.routes.draw do
  # Health check
  get "up" => "rails/health#show", as: :rails_health_check

  # Root and authentication
  root "dashboards#show"
  get "dashboard", to: "dashboards#show"
  get "login", to: "sessions#new"
  post "login", to: "sessions#create"
  get "signup", to: "registrations#new"
  post "signup", to: "registrations#create"
  get "logout", to: "sessions#destroy"
  delete "logout", to: "sessions#destroy"

  # Admin routes
  namespace :admin do
    resources :schools do
      resources :school_admins, only: [:new, :create]
    end
    resources :courses
    resources :batches
    resources :enrollments
  end

  # School Admin routes
  namespace :school_admin do
    get "dashboard", to: "dashboards#show"
    resource :school, only: [ :edit, :update ]
    resources :courses do
      resources :batches, only: [ :new, :create, :show ] do
        resources :students, only: [ :new, :create ]
        resources :enrollments, only: [ :update ]
      end
    end
  end

  # Student routes
  namespace :students do
    resources :batches, only: [ :index, :show, :new, :create ]
  end

  # API routes (v1)
  namespace :api do
    namespace :v1 do
      # Authentication
      post "auth/login", to: "auth#login"
      get "auth/me", to: "auth#me"

      # Admin API
      namespace :admin do
        resources :schools do
          resources :school_admins, only: [:create]
        end
        resources :courses
        resources :batches
        resources :enrollments
      end

      # School Admin API
      namespace :school_admin do
        resources :courses do
          resources :batches, only: [ :create, :show ] do
            resources :students, only: [ :create ]
            resources :enrollments, only: [ :update ]
          end
        end
      end

      # Student API
      namespace :students do
        resources :batches, only: [ :index, :show, :create ]
      end
    end
  end
end
