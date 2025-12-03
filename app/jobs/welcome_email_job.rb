class WelcomeEmailJob < ApplicationJob
  queue_as :default

  def perform(user_id)
    puts "_______________welcome email job___________________"
    user = User.find(user_id)

    UserMailer.welcome_email(user).deliver_later
    
  end
end
