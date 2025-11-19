class PostsController < ApplicationController
def index
    @posts = Post.all.order(created_at: :desc)  # List all tweets, newest first
    @post = Post.new  # Add this line—fixes the nil model error
end

def new
    @post = Post.new
end

def create
    @post = Post.new(post_params)
    if @post.save
    redirect_to root_path, notice: 'Tweet posted!'
    else
        render :new
    end
    end

def edit
    @post = Post.find(params[:id])
    end

def update
    @post = Post.find(params[:id])
    if @post.update(post_params)
    redirect_to root_path, notice: 'Tweet updated!'
    else
    render :edit
    end
end

def destroy
    @post = Post.find(params[:id])
    @post.destroy
    redirect_to root_path, status: :see_other, notice: 'Tweet deleted!'
end

    private

def post_params
    params.require(:post).permit(:content)
    end
end