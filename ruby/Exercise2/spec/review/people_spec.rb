require "spec_helper"

RSpec.describe Review::People do
  UNDER_16_DOB = DateTime.now - (15 * 365)

  describe "#initialize" do
    it "with name and dob" do
      default_dob = DateTime.now - (10 * 365)
      user = Review::People.new("Jany", default_dob)
      expect(user.name).to eq("Jany")
      expect(user.dob).to eq(default_dob)
    end

    it "without dob" do
      user = Review::People.new("Jany")
      expect(user.name).to eq("Jany")
      expect(user.dob).to_not be_nil
      expect(user.dob).to be <= UNDER_16_DOB
    end
  end
end
