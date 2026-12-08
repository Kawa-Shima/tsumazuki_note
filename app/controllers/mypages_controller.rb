class MypagesController < ApplicationController
  before_action :authenticate_user!
  def show
    @posts_count = current_user.posts.count
    @posts_count_category = current_user.posts.group(:category).count
  end
end
