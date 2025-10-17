class ProfilesController < ApplicationController
  def edit
    @profile = User.find_by(uid: session[:login_uid]).profile || Profile.new(user_id: User.find_by(uid: session[:login_uid]).id)
  end

  def update
    @profile = User.find_by(uid: session[:login_uid]).profile || Profile.new(user_id: User.find_by(uid: session[:login_uid]).id)
    if @profile.update(profile_params)
      redirect_to root_path, notice: "プロフィールを更新しました"
    else
      render :edit
    end
  end

  private

  def profile_params
    params.require(:profile).permit(:message)
  end
end
