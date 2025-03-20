class KyototopController < ApplicationController
 def index
 end
 def link
 end
 class KyototopController < ApplicationController
  def index
    # ルートアクセス時の処理
  end

  def show
    uuid = params[:uuid]
    # デバッグ用（ログに出力）
    Rails.logger.info "UUID received: #{uuid}"

    render plain: "UUID: #{uuid}"
  end
end
end
