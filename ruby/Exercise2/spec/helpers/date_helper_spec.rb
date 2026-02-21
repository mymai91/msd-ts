# frozen_string_literal: true

require "spec_helper"

RSpec.describe Helper do
  let(:helper) { Class.new { include Helper }.new }

  describe "#generate_date_based_on_age" do
    it "returns a DateTime based on the given years" do
      years = 10
      dob = DateTime.now - (years * Helper::DAYS_OF_YEAR)
      result = helper.generate_date_based_on_age(years)
      expect(result.strftime("%Y-%m-%dT%H:%M:%S")).to eq(dob.strftime("%Y-%m-%dT%H:%M:%S"))
    end

    it "raises ArgumentError if input is invalid" do
      expect { helper.generate_date_based_on_age(-1) }.to raise_error(ArgumentError, "Years is invalid")
      expect { helper.generate_date_based_on_age("one") }.to raise_error(ArgumentError, "Years is invalid")
    end
  end

  describe "#older_than?" do
    it "returns true if dob is older than the given age" do
      dob = DateTime.now - (20 * Helper::DAYS_OF_YEAR)
      expect(helper.older_than?(dob, 15)).to be(true)
    end

    it "returns false if dob is not older than the given age" do
      dob = DateTime.now - (10 * Helper::DAYS_OF_YEAR)
      expect(helper.older_than?(dob, 15)).to be(false)
    end
  end
end
