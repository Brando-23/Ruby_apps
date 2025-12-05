class UserMailer < ApplicationMailer

  default from: 'no-reply@example.com'

  def welcome_email(user)
    @user = user
    mail(to: @user.email, subject: "Hello, #{@user.email} Welcome to MyApp" )
  end
end
