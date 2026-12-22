Rails.application.routes.draw do
  root "shops#index"

  resources :shops, only: %i[index show]

  resources :news_articles do
    member do
      post :publish
    end
  end

  resources :subscribers, only: %i[new create]

  namespace :admin do
    get "dashboard", to: "dashboard#index"
  end

  get "about", to: "pages#about"
end
