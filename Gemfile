source "https://rubygems.org"

# Rails 本体
gem "rails", "~> 8.1.0"

# アセット管理
gem "propshaft"

# データベース
gem "sqlite3", ">= 2.1"

# Webサーバ
gem "puma", ">= 5.0"

# JavaScript関連
gem "importmap-rails"
gem "turbo-rails"
gem "stimulus-rails"

# JSON API
gem "jbuilder"

# パスワード暗号化
gem "bcrypt", "~> 3.1.17"

# Windows用タイムゾーン
gem "tzinfo-data", platforms: %i[ windows jruby ]

# Railsキャッシュ・ジョブ・ActionCable用
gem "solid_cache"
gem "solid_queue"
gem "solid_cable"

# 起動高速化
gem "bootsnap", require: false

# Dockerデプロイ用
gem "kamal", require: false

# Puma高速化
gem "thruster", require: false

# ActiveStorage変換用 (必要なら)
# gem "image_processing", "~> 1.2"

group :development, :test do
  # デバッグ
  gem "debug", platforms: %i[ mri windows ], require: "debug/prelude"

  # セキュリティ解析
  gem "brakeman", require: false

  # Rubyコード整形
  gem "rubocop-rails-omakase", require: false
end

group :development do
  # エラー画面でコンソール
  gem "web-console"
end

group :test do
  # システムテスト
  gem "capybara"
  gem "selenium-webdriver"
end
