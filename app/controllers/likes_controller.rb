class LikesController < ApplicationController
  before_action :require_login

  def create
    tweet = Tweet.find(params[:tweet_id])
    current_user.like_tweets << tweet
    redirect_to root_path
  end

  def destroy
    tweet = Tweet.find(params[:id])
    current_user.likes.find_by(tweet_id: tweet.id).destroy
    redirect_to root_path
  end

  private

  def require_login
    redirect_to login_path unless session[:login_uid]
  end

  def current_user
    User.find_by(uid: session[:login_uid])
  end
end
