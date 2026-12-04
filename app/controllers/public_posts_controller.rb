class PublicPostsController < ApplicationController
  before_action :authenticate_user!

  def index
    @q = Post.where(is_public: true).ransack(params[:q])
    @posts = @q.result(distinct: true)

    @tag_names = Tag.joins(:posts)
                    .where(posts: { is_public: true })
                    .distinct
                    .order(:name)
                    .pluck(:name)
  end
  

  def show
     @posts = Post.where(is_public: true)
     @post = @posts.find(params[:id])
  end
end
