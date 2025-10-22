Rails.application.routes.draw do
  # get 'topics/index'
  # get 'topics/show'
  # get 'topics/new'
  # get 'topics/edit'
  resources :topics do
    resources :posts
  end

  # get 'posts/index'
  # get 'posts/show'
  # get 'posts/new'
  # get 'posts/edit'
  # For details on the DSL available within this file, see https://guides.rubyonrails.org/routing.html
end
