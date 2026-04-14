# frozen_string_literal: true

class EmailSubscriptionPolicy < ApplicationPolicy
  def index?
    role.can?(:manage_settings)
  end

  def enable?
    role.can?(:manage_settings)
  end

  def disable?
    role.can?(:manage_settings)
  end
end
