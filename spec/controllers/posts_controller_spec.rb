require 'rails_helper'

RSpec.describe PostsController, type: :controller do
  let!(:topic) { Topic.create!(name: "Rails") }
  let!(:post_record) { topic.posts.create!(title: "Hello", body: "World") }

  describe "GET #index" do
    it "returns http success" do
      get :index, params: { topic_id: topic.id }
      expect(response).to have_http_status(:success)
    end

    it "assigns @posts" do
      get :index, params: { topic_id: topic.id }
      expect(assigns(:posts)).to eq([post_record])
    end
  end

  describe "GET #show" do
    it "returns http success" do
      get :show, params: { topic_id: topic.id, id: post_record.id }
      expect(response).to have_http_status(:success)
    end

    it "assigns the requested post to @post" do
      get :show, params: { topic_id: topic.id, id: post_record.id }
      expect(assigns(:post)).to eq(post_record)
    end
  end

  describe "GET #new" do
    it "returns http success" do
      get :new, params: { topic_id: topic.id }
      expect(response).to have_http_status(:success)
    end

    it "builds a new post" do
      get :new, params: { topic_id: topic.id }
      expect(assigns(:post)).to be_a_new(Post)
    end
  end

  describe "GET #edit" do
    it "returns http success" do
      get :edit, params: { topic_id: topic.id, id: post_record.id }
      expect(response).to have_http_status(:success)
    end
  end

  describe "POST #create" do
    context "with valid attributes" do
      it "creates a new post" do
        expect {
          post :create, params: { topic_id: topic.id, post: { title: "New Post", body: "Body" } }
        }.to change(Post, :count).by(1)
      end

      it "redirects to the post show page" do
        post :create, params: { topic_id: topic.id, post: { title: "New Post", body: "Body" } }
        expect(response).to redirect_to(topic_post_path(topic, Post.last))
      end
    end

    context "with invalid attributes" do
      it "does not save the post" do
        expect {
          post :create, params: { topic_id: topic.id, post: { title: "", body: "" } }
        }.not_to change(Post, :count)
      end

      it "renders the new template" do
        post :create, params: { topic_id: topic.id, post: { title: "", body: "" } }
        expect(response).to render_template(:new)
      end
    end
  end

  describe "PATCH #update" do
    context "with valid attributes" do
      it "updates the post" do
        patch :update, params: { topic_id: topic.id, id: post_record.id, post: { title: "Updated" } }
        post_record.reload
        expect(post_record.title).to eq("Updated")
      end

      it "redirects to the post" do
        patch :update, params: { topic_id: topic.id, id: post_record.id, post: { title: "Updated" } }
        expect(response).to redirect_to(topic_post_path(topic, post_record))
      end
    end

    context "with invalid attributes" do
      it "does not update the post" do
        patch :update, params: { topic_id: topic.id, id: post_record.id, post: { title: "" } }
        post_record.reload
        expect(post_record.title).to eq("Hello")
      end

      it "renders the edit template" do
        patch :update, params: { topic_id: topic.id, id: post_record.id, post: { title: "" } }
        expect(response).to render_template(:edit)
      end
    end
  end

  describe "DELETE #destroy" do
    it "deletes the post" do
      expect {
        delete :destroy, params: { topic_id: topic.id, id: post_record.id }
      }.to change(Post, :count).by(-1)
    end

    it "redirects to posts index" do
      delete :destroy, params: { topic_id: topic.id, id: post_record.id }
      expect(response).to redirect_to(topic_posts_path(topic))
    end
  end
end
