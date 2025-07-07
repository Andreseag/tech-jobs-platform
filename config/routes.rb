Rails.application.routes.draw do
  resources :companies do
    resources :jobs, only: [:new, :create]
  end

  resources :jobs, only: [:index, :show]
end
