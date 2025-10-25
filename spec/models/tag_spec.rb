require 'rails_helper'

RSpec.describe Tag, type: :model do
  
  it "is valid with a name" do 
    expect(Tag.new(name: "Sample Tag")).to be_valid
  end

  it "is invalid without a name" do 
    expect(Tag.new(name: "")).not_to be_valid
  end
end
