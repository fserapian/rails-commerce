module Admin
  class BaseController < ApplicationController
    before_action :authenticate_admin

    private

    def authenticate_admin
      authenticate_or_request_with_http_basic("Rails Commerce Admin") do |username, password|
        expected_username, expected_password = admin_credentials

        next false if expected_username.blank? || expected_password.blank?

        ActiveSupport::SecurityUtils.secure_compare(username, expected_username) &
          ActiveSupport::SecurityUtils.secure_compare(password, expected_password)
      end
    end

    def admin_credentials
      username = Rails.application.credentials.dig(:admin, :username).presence || ENV["ADMIN_USERNAME"].presence
      password = Rails.application.credentials.dig(:admin, :password).presence || ENV["ADMIN_PASSWORD"].presence

      unless Rails.env.production?
        username ||= "admin"
        password ||= "password"
      end

      [ username.to_s, password.to_s ]
    end
  end
end
