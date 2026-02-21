# frozen_string_literal: true

require "spec_helper"

RSpec.describe Review::People do
  let(:under_16_dob) { DateTime.now - (15 * Helper::DAYS_OF_YEAR) }

  describe "#initialize" do
    it "with name and dob" do
      default_dob = DateTime.now - (10 * Helper::DAYS_OF_YEAR)
      user = described_class.new("Jany", default_dob)
      expect(user.name).to eq("Jany")
      expect(user.dob.strftime("%Y-%m-%dT%H:%M:%S")).to eq(default_dob.strftime("%Y-%m-%dT%H:%M:%S"))
    end

    it "without dob" do
      user = described_class.new("Jany")

      expect(user.name).to eq("Jany")
      expect(user.dob).not_to be_nil
      expect(user.dob.strftime("%Y-%m-%dT%H:%M:%S")).to eq(under_16_dob.strftime("%Y-%m-%dT%H:%M:%S"))
    end
  end
end
