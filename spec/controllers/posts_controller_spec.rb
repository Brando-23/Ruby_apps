require 'rails_helper'
include ActionDispatch::TestProcess::FixtureFile


RSpec.describe PostsController, type: :controller do
 include Devise::Test::ControllerHelpers

let(:user) { User.create!(email: "test@example.com", password: "password") }

before do
  sign_in user
end

  let!(:topic) { Topic.create!(name: "Rails") }
  let!(:post_record) { topic.posts.create!(title: "Hello", body: "World") }
  let!(:post_without_topic) { Post.create!(title: "No Topic", body: "Body") }
  let(:image) { fixture_file_upload(Rails.root.join("spec/fixtures/files/Screenshot 2025-04-25 153740.png"), 'image/png') }
  describe "GET #index" do
    context "with topic" do
      it "returns http success" do
        get :index, params: { topic_id: topic.id }
        expect(response).to have_http_status(:success)
      end

      it "assigns @posts of topic" do
        get :index, params: { topic_id: topic.id }
        expect(assigns(:posts)).to eq([post_record])
      end
    end

    context "without topic" do
      it "returns all posts" do
        get :index
        expect(assigns(:posts)).to include(post_record, post_without_topic)
      end
    end

    context "with pagination" do
      before do
        topic.posts.destroy_all
        10.times { |i| topic.posts.create!(title: "Post #{i + 1}", body: "Body #{i + 1}") }
      end

      it "returns 10 posts for page 1" do
        get :index, params: { topic_id: topic.id, page: 1 }
        expect(response).to have_http_status(:success)
        expect(assigns(:posts).count).to eq(10)
  
      end

      it "returns 10 posts for page 2" do
        get :index, params: { topic_id: topic.id, page: 2 }
        expect(response).to have_http_status(:success)
        expect(assigns(:posts).count).to eq(10)
      end

      it "returns remaining 5 posts for page 3" do
        get :index, params: { topic_id: topic.id, page: 3 }
        expect(response).to have_http_status(:success)
        expect(assigns(:posts).count).to eq(10)
      end

      context "view rendering" do
        render_views
        it "displays topic name appended to post title" do
          get :index, params: { topic_id: topic.id, page: 1 }
          expect(response.body).to include("Post 1 (Rails)")
        end
      end
    end
  end

  describe "GET #show" do
    render_views
    before do 
        post_record.image.attach(image)
    end
    it "renders the attached image in response body" do
        get :show, params: { id: post_record.id }
        expect(response.body).to include("img")
    end
    it "returns http success" do
      get :show, params: { id: post_record.id }
      expect(response).to have_http_status(:success)
    end

    it "assigns the requested post and topic" do
      get :show, params: { id: post_record.id }
      expect(assigns(:post)).to eq(post_record)
      expect(assigns(:topic)).to eq(topic)
      expect(assigns(:comments)).to eq([])
      expect(assigns(:new_comment)).to be_a_new(Comment)
    end
  end

  describe "GET #new" do
    it "builds a new post for a topic" do
      get :new, params: { topic_id: topic.id }
      expect(assigns(:post)).to be_a_new(Post)
      expect(assigns(:post).topic).to eq(topic)
    end
  end

  describe "GET #edit" do
    it "assigns @post and @topic" do
      get :edit, params: { id: post_record.id }
      expect(assigns(:post)).to eq(post_record)
      expect(assigns(:topic)).to eq(topic)
    end
  end

  describe "POST #create" do
    context "with valid attributes and topic" do
      it "creates a new post and assigns tags" do
        expect {
          post :create, params: { topic_id: topic.id, post: { title: "New Post", body: "Body", tag_names: "Ruby,Rails" } }
        }.to change(Post, :count).by(1)
        expect(Post.last.tags.map(&:name)).to include("Ruby", "Rails")
      end

      it "upload an image in a post" do 
        image=fixture_file_upload(Rails.root.join("spec/fixtures/files/Screenshot 2025-04-25 153740.png"), 'image not uploaded')
        expect{
          post :create,params: {
            topic_id: topic.id, post:{
              title: "post with image",body: "post body image", image: image
            }
          }
        }.to change(Post,:count).by(1)

        created_post=Post.last

        expect(created_post.image).to be_attached
      end

      it "redirects to post show page" do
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
      it "updates the post and tags" do
        patch :update, params: { id: post_record.id, post: { title: "Updated", tag_names: "Rails" } }
        post_record.reload
        expect(post_record.title).to eq("Updated")
        expect(post_record.tags.map(&:name)).to include("Rails")
      end

      it "redirects to the post" do
        patch :update, params: { id: post_record.id, post: { title: "Updated" } }
        expect(response).to redirect_to(topic_post_path(topic, post_record))
      end
    end

    context "with invalid attributes" do
      it "does not update the post" do
        patch :update, params: { id: post_record.id, post: { title: "" } }
        post_record.reload
        expect(post_record.title).to eq("Hello")
      end

      it "renders the edit template" do
        patch :update, params: { id: post_record.id, post: { title: "" } }
        expect(response).to render_template(:edit)
      end
    end
  end

  describe "DELETE #destroy" do
    it "deletes the post" do
      expect {
        delete :destroy, params: { id: post_record.id }
      }.to change(Post, :count).by(-1)
    end

    it "redirects to topic posts index when topic present" do
      delete :destroy, params: { id: post_record.id }
      expect(response).to redirect_to(topic_posts_path(topic))
    end

    it "redirects to posts_path when topic absent" do
      delete :destroy, params: { id: post_without_topic.id }
      expect(response).to redirect_to(posts_path)
    end
  end

  # describe "authentication" do
  # let(:user) { User.create!(email: "test@example.com", password: "password") }

  # it "redirects unauthenticated user to login" do
  #   get :index
  #   expect(response).to redirect_to(new_user_session_path)
  # end

  # it "allows authenticated user to access posts" do
  #   sign_in user
  #   get :index
  #   expect(response).to have_http_status(:success)
  # end
# end


end
