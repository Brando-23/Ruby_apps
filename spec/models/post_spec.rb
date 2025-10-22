require 'rails_helper'

Rspec.describe Post do 
  it "is valid with title and body" do 
    expect(Post.new(title: "Test1", body: "This is a test1 body")).to be_valid
  end

  it "is invalid without title" do 
    expect(Post.new(body: "This is a test1 body")).not_to be_valid
  end

  it "is invalid without body" do 
    expect(Post.new(title: "Test1")).not_to be_valid
  end
end