Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/*
  get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
  get "manifest" => "rails/pwa#manifest", as: :pwa_manifest

  # Defines the root path route ("/")
  # root "posts#index"
  get 'kyototop/index' => 'kyototop#index'
  get 'kyototop/link' => 'kyototop#link'
  get 'b49b0dbd-8123-4710-b966-ddf2c49288a7', to: 'your_controller#your_action'
  get '/:uuid', to: 'kyototop#show', constraints: { uuid: /[0-9a-fA-F\-]{36}/ }
  get 'tweets/new' => 'tweets#new'
  get 'tweets' => 'tweets#index'
  post 'tweets' => 'tweets#create'
  get 'tweets/:id' => 'tweets#show',as: 'tweet'
  patch 'tweets/:id' => 'tweets#update'
  delete 'tweets/:id' => 'tweets#destroy'
  get 'tweets/:id/edit' => 'tweets#edit', as:'edit_tweet'
  root 'kyototop#index'
end
