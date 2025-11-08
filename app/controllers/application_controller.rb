class ApplicationController < ActionController::Base
  before_action :authenticate_user!
  rescue_from CanCan::AccessDenied do |exception|
    redirect_to root_path, alert: "You are not authorized"
  end
  protected

  #login
  def after_sign_in_path_for(resource)
    topics_path 
  end

  #signup
  def after_sign_up_path_for(resource)
    session_path
  end

  def after_sign_out_path_for(resource_or_scope)
    new_user_session_path
  end
end
