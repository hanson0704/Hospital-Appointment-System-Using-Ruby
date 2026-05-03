Rails.application.routes.draw do
  devise_for :users   # ← just this, no controllers: option

  root "dashboard#index"

  resources :appointments do
    member do
      patch :confirm
      patch :cancel
      patch :complete
    end
    collection do
      get :my_appointments
    end
  end

  resources :doctors, only: [ :index, :show ]
  resources :patients, only: [ :index, :show, :edit, :update ]

  namespace :admin do
    get "/", to: "admin/dashboard#index", as: :admin_dashboard
    resources :doctors
    resources :patients
    resources :appointments
    resources :users
  end

  get "dashboard", to: "dashboard#index"
end
