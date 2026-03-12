class BlogsController < ApplicationController
  before_action :authenticate_user!

  def index
    @blogs = Blog.includes(:comments)
    render json: @blogs.as_json(include: :comments), status: :ok
  end

  def create
    @blog = current_user.blogs.build(blog_params)
    if @blog.save
      render json: { message: "Blog saved successfully", blog: @blog }, status: :created
    else
      render json: { errors: @blog.errors.full_messages }, status: :unprocessable_entity
    end
  end

  private

  def blog_params
    params.require(:blog).permit(:title, :content)
  end
end
