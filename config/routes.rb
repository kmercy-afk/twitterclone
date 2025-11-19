Rails.application.routes.draw do
  root 'posts#index'  # Home page shows all tweets

  resources :posts, only: [:index, :new, :create, :edit, :update, :destroy]
  # This generates:
  # GET    /          posts#index
  # GET    /posts/new posts#new
  # POST   /posts     posts#create
  # GET    /posts/:id/edit  posts#edit
  # PATCH  /posts/:id posts#update
  # DELETE /posts/:id posts#destroy
  # (No 'show' route since you don't need single-post views)
end