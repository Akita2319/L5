class TopController < ApplicationController
  def main
    @tweets = Tweet.all.order(created_at: :desc)
  end

  def login_form
  end

  def login
    user = User.find_by(uid: params[:uid])
    if user && user.authenticate(params[:password])
      session[:login_uid] = user.uid
      redirect_to root_path
    else
      flash[:alert] = "ログイン失敗"
      render :login_form
    end
  end

  def logout
    session[:login_uid] = nil
    redirect_to root_path
  end
end
