class CommentsController < ApplicationController
  before_action :authorize_request
  before_action :set_post, only: [:create, :index]
  before_action :set_comment, only: [:show, :update, :destroy]
  before_action :check_owner, only: [:update, :destroy]

  # GET /posts/:post_id/comments
  def index
    comments = @post.comments.includes(:user)
    render json: comments.as_json(include: { user: { only: [:id, :name, :email] } }, only: [:id, :content, :user_id])
  end

  # POST /posts/:post_id/comments
  def create
    comment = @post.comments.new(comment_params)
    comment.user = @current_user

    if comment.save
      render json: comment.as_json(include: { user: { only: [:id, :name, :email] } }), status: :created
    else
      render json: { errors: comment.errors.full_messages }, status: :unprocessable_entity
    end
  end

  # GET /comments/:id
  def show
    render json: @comment.as_json(include: { user: { only: [:id, :name, :email] } })
  end

  # PUT /comments/:id
  def update
    if @comment.update(comment_params)
      render json: @comment.as_json(include: { user: { only: [:id, :name, :email] } })
    else
      render json: { errors: @comment.errors.full_messages }, status: :unprocessable_entity
    end
  end

  # DELETE /comments/:id
  def destroy
    @comment.destroy
    head :no_content
  end

  private

  def set_post
    @post = Post.find(params[:post_id])
  end

  def set_comment
    @comment = Comment.find(params[:id])
  end

  def check_owner
    render json: { error: 'Not Authorized' }, status: :unauthorized unless @comment.user_id == @current_user.id
  end

  def comment_params
    params.require(:comment).permit(:content)
  end
end
