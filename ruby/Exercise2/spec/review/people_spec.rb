require "spec_helper"

RSpec.describe Review::People do
  DAYS_OF_YEAR = 365
  DEFAULT_AGE_YEARS = 15
  UNDER_16_DOB = DateTime.now - (DEFAULT_AGE_YEARS * DAYS_OF_YEAR)

  describe "#initialize" do
    it "with name and dob" do
      default_dob = DateTime.now - (10 * DAYS_OF_YEAR)
      user = Review::People.new("Jany", default_dob)
      expect(user.name).to eq("Jany")
      expect(user.dob.strftime("%Y-%m-%dT%H:%M:%S")).to eq(default_dob.strftime("%Y-%m-%dT%H:%M:%S"))
    end

    it "without dob" do
      user = Review::People.new("Jany")

      expect(user.name).to eq("Jany")
      expect(user.dob).to_not be_nil
      expect(user.dob.strftime("%Y-%m-%dT%H:%M:%S")).to eq(UNDER_16_DOB.strftime("%Y-%m-%dT%H:%M:%S"))
    end
  end
end
