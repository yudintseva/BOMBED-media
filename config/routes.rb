Rails.application.routes.draw do
  # Главная
  root 'pages#home'

  # О проекте
  get "/about", to: "pages#about"

  # Публичные разделы
  resources :categories, only: [:index, :show]
  resources :posts, only: [:index, :show]

  # 💌 Форма подписки
  resources :subscriptions, only: [:create, :index]



  # Splash
  get "/splash", to: "pages#splash"

  # Админка
  namespace :admin do
  resources :posts
  root to: "posts#index"   
end

end


