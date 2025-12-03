Rails.application.routes.draw do
  # if Rails.env.development?
  #   mount LetterOpenerWeb::Engine,at: '/letter_opener'
  # end
  devise_for :users
  root "topics#index"
  resources :topics do
    resources :posts
  end
  resources :posts, only: [:index, :new, :create, :show, :edit, :update, :destroy] do 
    resources :comments, only: [:create, :destroy]
  end
  resources :tags, only: [:index, :show, :new, :create, :edit, :update, :destroy]

  resources :posts do 
    resources :ratings, only: [:create]
  end

  resources :posts do 
    member do 
      post :mark_as_read
    end
  end

  resources :comments do
    resources :user_comment_ratings, only: [:new, :create, :index]
  end
end
