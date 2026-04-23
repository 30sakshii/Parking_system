Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  post '/users', to: 'users#create'
  get '/users', to: 'users#index'
  get '/users/:id', to: 'users#show'
  patch '/users/:id', to: 'users#deactivate'
  get '/users/:id/bookings', to: 'users#bookings'
 

  get '/cities', to: 'city_locations#index'
  get 'cities/:city/locations', to: 'city_locations#location'
  post '/city_locations', to: 'city_locations#create'
  get '/city_locations/:id', to: 'city_locations#show'
  put '/city_locations/:id', to: 'city_locations#update'
  patch 'city_locations/:id', to: 'city_locations#deactivate'
  get '/city_locations/:id/bookings', to: 'city_locations#bookings'
  
  # resources :city_locations

  post '/parkings', to: 'parkings#create'
  get '/parkings', to: 'parkings#index'
  get '/parkings/:id', to: 'parkings#show'
  patch '/parkings/:id', to: 'parkings#deactivate'
  
  post '/bookings', to: 'bookings#create'
  get '/bookings', to: 'bookings#index'
  get '/bookings/:id', to: 'bookings#show'
  patch '/bookings/:id/confirm', to: 'bookings#confirm'
  patch '/bookings/:id/cancel', to: 'bookings#cancel'
  # Defines the root path route ("/")
  # root "posts#index"
end
