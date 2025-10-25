Rails.application.routes.draw do
  # Главная
  root 'pages#home'

  # О проекте
  get "/about", to: "pages#about"

  # Публичные разделы
  resources :categories, only: [:index, :show]
  resources :posts, only: [:index, :show]

  # 💌 Добавляем маршрут для формы подписки
  resources :subscriptions, only: [:create]

  # Админка
  namespace :admin do
    resources :posts  # ← полный CRUD
  end
end
