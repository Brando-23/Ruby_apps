# frozen_string_literal: true

class Ability
  include CanCan::Ability

  def initialize(user)
    user||=User.new

    can :manage, Post, user_id: user.id

    can :manage, Comment, user_id=user.id 

    can :read,Post
    can :read,Comment
    
  end
end
