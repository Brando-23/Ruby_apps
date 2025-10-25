require 'rails_helper'

RSpec.describe Comment, type: :model do
  let(:post_record) { Post.create!(title: "Test Post", body: "Post body") }
  it "is valid with author and body" do 
    expect(Comment.new(author: "the author1",body: "the body",post: post_record)).to be_valid 
  end
  it "is valid without author" do 
    expect(Comment.new(body: "the body",post: post_record)).not_to be_valid 
  end
  it "is valid without body" do 
    expect(Comment.new(author: "the author1",post: post_record)).not_to be_valid 
  end
end
