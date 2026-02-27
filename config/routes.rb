Rails.application.routes.draw do
  get "lists/index"
  get "lists/show"
  get "lists/new"
  get "lists/create"
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  root "lists#index"

  get "lists/:list_id/bookmarks", to: "bookmarks#index"
  post "lists/:list_id/bookmarks", to: "bookmarks#create"
  get "lists/:list_id/bookmarks/new", to: "bookmarks#new"
  get "lists/:list_id/bookmarks/:id/edit", to: "bookmarks#edit"
  get "lists/:list_id/bookmarks/:id", to: "bookmarks#show"
  patch "lists/:list_id/bookmarks/:id", to: "bookmarks#update"
  delete "/lists/:list_id/bookmarks/:id", to: "bookmarks#destroy"

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  # root "posts#index"
  resources :lists do
    resources :bookmarks
  end


end
