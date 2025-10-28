class Admin::PostsController < ApplicationController
  before_action :set_post, only: %i[ show edit update destroy ]

  # GET /admin/posts
  def index
    @posts = Post.recent
  end

  # GET /admin/posts/1
  def show; end

  # GET /admin/posts/new
  def new
    @post = Post.new
  end

  # GET /admin/posts/1/edit
  def edit; end

  # POST /admin/posts
  def create
    @post = Post.new(post_params)

    if @post.save
      redirect_to admin_posts_path, notice: "✅ Пост успешно создан!"
    else
      render :new, status: :unprocessable_entity
    end
  end

  # PATCH/PUT /admin/posts/1
  def update
    if @post.update(post_params)
      redirect_to admin_posts_path, notice: "✅ Пост успешно обновлён!", status: :see_other
    else
      render :edit, status: :unprocessable_entity
    end
  end

  # DELETE /admin/posts/1
  def destroy
    @post.destroy!
    redirect_to admin_posts_path, notice: "✅ Пост удалён!", status: :see_other
  end

  private

    def set_post
      @post = Post.find(params[:id])
    end

    def post_params
      params.require(:post).permit(:title, :body, :category_id)
    end
end