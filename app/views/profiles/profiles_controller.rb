class ProfilesController < ApplicationController
  def new
    # ログイン中ユーザーを取得
    @user = User.find_by(uid: session[:login_uid])

    # 万一ログインしていない場合はリダイレクト
    if @user.nil?
      redirect_to login_path, alert: "ログインしてください"
      return
    end

    # すでにプロフィールがある場合は編集ページへ
    if @user.profile.present?
      redirect_to edit_profile_path(@user.profile)
      return
    end

    # 新規プロフィール作成用インスタンス
    @profile = @user.build_profile
  end

  def create
    @user = User.find_by(uid: session[:login_uid])
    if @user.nil?
      redirect_to login_path, alert: "ログインしてください"
      return
    end

    @profile = @user.build_profile(profile_params)
    if @profile.save
      redirect_to tweets_path, notice: "プロフィールを作成しました"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @profile = Profile.find(params[:id])
  end

  def update
    @profile = Profile.find(params[:id])
    if @profile.update(profile_params)
      redirect_to tweets_path, notice: "プロフィールを更新しました"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def profile_params
    params.require(:profile).permit(:message)
  end
end
