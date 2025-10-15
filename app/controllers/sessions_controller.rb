class SessionsController < ApplicationController
  def new
    # ログインフォーム表示
  end

  def create
    user = User.find_by(uid: params[:uid])
    if user&.authenticate(params[:password])
      session[:login_uid] = user.uid
      redirect_to root_path
    else
      flash.now[:alert] = "ログイン失敗"
      render :new
    end
  end

  def destroy
    session[:login_uid] = nil
    redirect_to root_path
  end
end
