Rails.application.routes.draw do
  resources :players, only: [:index, :new, :create, :destroy]
  resources :matches, only: [:new, :create]

  root "players#index"
end
