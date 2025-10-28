class SubscriptionsController < ApplicationController
  def index
    @subscriptions = Subscription.all.order(created_at: :desc)
  end

 def create
  @subscription = Subscription.new(subscription_params)

  if @subscription.save
    redirect_to request.referer || root_path, notice: "Вы успешно подписались! 🎉"
  elsif Subscription.exists?(email: @subscription.email)
    redirect_to request.referer || root_path, notice: "Вы уже подписаны 😊"
  else
    redirect_to request.referer || root_path, alert: "Введите корректный e-mail."
  end
end

  private

  def subscription_params
    params.require(:subscription).permit(:email)
  end
end
