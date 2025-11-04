class ApplicationController < ActionController::Base
  before_action :authenticate_user!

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
