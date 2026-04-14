# frozen_string_literal: true

class Admin::EmailSubscriptionsController < Admin::BaseController
  def index
    authorize :email_subscription, :index?

    @enabled = Setting.email_subscriptions
    @roles = UserRole.where('permissions & ? = ?', UserRole::FLAGS[:manage_email_subscriptions], UserRole::FLAGS[:manage_email_subscriptions])
    @accounts = Account.local.joins(:email_subscriptions).where.associated(:email_subscriptions).includes(:user)
  end

  def disable
    authorize :email_subscription, :disable?
    Setting.email_subscriptions = false
    redirect_to admin_email_subscriptions_path
  end
end
