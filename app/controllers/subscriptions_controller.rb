class SubscriptionsController < ApplicationController
  def create
    email = params[:email]
    Rails.logger.info "📝 Новый подписчик: #{email}"
    redirect_to about_path, notice: "Спасибо! Мы свяжемся с вами при запуске."
  end
end
