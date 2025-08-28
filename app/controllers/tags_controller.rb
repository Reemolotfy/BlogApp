class TagsController < ApplicationController
  before_action :authorize_request

  # GET /tags
  def index
    tags = Tag.all
    render json: tags
  end

  # GET /tags/:id
  def show
    tag = Tag.find(params[:id])
    render json: tag
  end

  # POST /tags
  def create
    tag = Tag.new(tag_params)
    if tag.save
      render json: tag, status: :created
    else
      render json: { errors: tag.errors.full_messages }, status: :unprocessable_entity
    end
  end

  private

  def tag_params
    params.require(:tag).permit(:name)
  end
end
