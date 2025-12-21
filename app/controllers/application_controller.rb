class ApplicationController < ActionController::Base
  include Authenticatable

  allow_browser versions: :modern
  protect_from_forgery with: :exception
  before_action :require_authentication
end
