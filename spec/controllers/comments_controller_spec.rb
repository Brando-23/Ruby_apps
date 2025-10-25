require 'rails_helper'

RSpec.describe CommentsController, type: :controller do 

  let(:post_record){ Post.create!(title: "Sample Post", body: "This is a sample post.")}

  describe "POST#create" do 
    context "with valid params" do 
      it "creates a new comment" do 
        expect{
          post :create, params: {post_id: post_record.id, comment: {author: "John",body: "Nice post!"}}
        }.to change(Comment, :count).by(1)

        expect(response).to  redirect_to post_path(post_record)
        expect(flash[:notice]).to eq("Comment added.")
      end
    end

    context "with invalid params" do 
      it "does not create a new comment and re-renders the post show template" do 
        expect{
          post :create,params: {post_id: post_record.id, comment: {author: "", body: ""}}
      }.not_to change(Comment,:count) 

      expect(response).to render_template("posts/show")
      expect(flash[:alert]).to eq("Unable to save comment.")  
      end
    end
  end


  describe "DELETE#destroy" do
    it "deletes the comment and redirects to the post show page" do 
      comment = post_record.comments.create!(author: "Jane", body: "Great post!")
      expect{
        delete :destroy,params: {post_id: post_record.id, id: comment.id}
    }.to change(Comment,:count).by(-1)

    expect(response).to redirect_to(post_path(post_record))
    expect(flash[:notice]).to  eq("Comment deleted.")
    end
  end
end