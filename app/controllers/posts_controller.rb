class PostsController < ApplicationController
  before_action :authenticate_user!

  def new
    @post = current_user.posts.build
  end

  def create
    @post = current_user.posts.build(post_params.except(:status))
    if @post.save
      redirect_to posts_path, notice: "投稿が作成されました。"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def index
    @q = current_user.posts.ransack(params[:q])
    @posts = @q.result(distinct: true)

    @tag_names = Tag.joins(:posts)
                    .where(posts: { user_id: current_user.id })
                    .distinct
                    .order(:name)
                    .pluck(:name)
  end

  def show
    @post = current_user.posts.find(params[:id])
  end

  def edit
    @post = current_user.posts.find(params[:id])
    @post.tag_names = @post.tags.pluck(:name).join(", ")
  end

  def update
    @post = current_user.posts.find(params[:id])
    if @post.update(post_params)
      redirect_to post_path(@post), notice: "投稿が更新されました。"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @post = current_user.posts.find(params[:id])
    @post.destroy
    redirect_to posts_path, notice: "投稿が削除されました。"
  end

  def select_best_answer
    @post = current_user.posts.find(params[:id])
    @solution = @post.solutions.find(params[:solution_id])
    if @post.update(best_answer: @solution)
      redirect_to post_path(@post), notice: "ベストアンサーが選択されました。", status: :see_other
    else
      redirect_to post_path(@post), alert: "ベストアンサーの選択に失敗しました。", status: :see_other
    end
  end

  private
  def post_params
    params.require(:post).permit(:title, :content, :date, :category, :tag_names, :status, :is_public)
  end
end
