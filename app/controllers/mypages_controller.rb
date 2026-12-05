class MypagesController < ApplicationController
  before_action :authenticate_user!
  def show
    @posts_count = current_user.posts.count
  end
end
