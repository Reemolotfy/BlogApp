class PostsController < ApplicationController
  before_action :authorize_request
  before_action :set_post, only: [:show, :update, :destroy]
  before_action :check_owner, only: [:update, :destroy]

  # GET /posts
  def index
    posts = Post.includes(:tags, :user, comments: :user).all
    render json: posts.as_json(
      include: {
        user: { only: [:id, :name, :email] },
        tags: { only: [:id, :name] },
        comments: {
          include: { user: { only: [:id, :name, :email] } },
          only: [:id, :content, :user_id]
        }
      },
      only: [:id, :title, :content, :user_id]
    )
  end

  # GET /posts/:id
  def show
    render json: @post.as_json(
      include: {
        user: { only: [:id, :name, :email] },
        tags: { only: [:id, :name] },
        comments: {
          include: { user: { only: [:id, :name, :email] } },
          only: [:id, :content, :user_id]
        }
      },
      only: [:id, :title, :content, :user_id]
    )
  end

  # POST /posts
  def create
    post = @current_user.posts.new(post_params)
    handle_tags(post)

    if post.save
      DeletePostJob.set(wait: 24.hours).perform_later(post.id)
      render json: post.as_json(include: { tags: { only: [:id, :name] }, user: { only: [:id, :name, :email] }, comments: { include: { user: { only: [:id, :name, :email] } }, only: [:id, :content, :user_id] } }), status: :created
    else
      render json: { errors: post.errors.full_messages }, status: :unprocessable_entity
    end
  end

  # PUT /posts/:id
  def update
    handle_tags(@post)

    if @post.update(post_params)
      render json: @post.as_json(include: { tags: { only: [:id, :name] }, user: { only: [:id, :name, :email] }, comments: { include: { user: { only: [:id, :name, :email] } }, only: [:id, :content, :user_id] } })
    else
      render json: { errors: @post.errors.full_messages }, status: :unprocessable_entity
    end
  end

  # DELETE /posts/:id
  def destroy
    @post.destroy
    head :no_content
  end

  private

  def set_post
    @post = Post.find(params[:id])
  end

  def check_owner
    render json: { error: 'Not Authorized' }, status: :unauthorized unless @post.user_id == @current_user.id
  end

  def post_params
    params.require(:post).permit(:title, :content, tag_ids: [], tag_names: [])
  end

  def handle_tags(post)
    if params[:post][:tag_ids].present?
      post.tags = Tag.where(id: params[:post][:tag_ids])
    elsif params[:post][:tag_names].present?
      tags = params[:post][:tag_names].map { |name| Tag.find_or_create_by!(name: name) }
      post.tags = tags
    end
  end
end
