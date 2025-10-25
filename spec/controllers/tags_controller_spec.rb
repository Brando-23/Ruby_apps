require 'rails_helper'

RSpec.describe TagsController, type: :controller do 
  let!(:tag) {Tag.create!(name: "Ruby")}

  describe "POST#create" do 
    it "creates a new tag with valid params" do 
      expect{
        post :create, params: {tag: {name: "Rails"}}
    }.to change(Tag,:count).by(1)
    end
  end

  describe "DELETE#destroy" do 
    it "deletes the tag and redirects to tags index" do
      expect{
        delete :destroy, params: {id: tag.id}
    }.to change(Tag,:count).by(-1)
    end
  end

  describe "PATCH#update" do 
    it "updates the tag with valid params" do
      patch :update, params: {id: tag.id, tag: {name: "Updated Tag"}}
      expect(tag.reload.name).to  eq("Updated Tag")
    end
  end
end