# frozen_string_literal: true

require "spec_helper"

RSpec.describe Review::BirthingUnit do
  let(:thirty_years) { 30 }
  let(:first_time_people_count) { 1 }
  let(:second_time_people_count) { 2 }

  describe "#initialize" do
    it "initializes with an empty list of people" do
      birthing_unit = described_class.new
      expect(birthing_unit.instance_variable_get(:@people).length).to eq(0)
    end
  end

  describe "#get_people" do
    context "when input is greater than 0" do
      let(:birthing_unit) { described_class.new }

      it "first time triggers and returns list of people" do
        people = birthing_unit.get_people(first_time_people_count)
        expect(people.length).to eq(first_time_people_count)
        expect(birthing_unit.instance_variable_get(:@people).length).to eq(first_time_people_count)
      end

      it "subsequent time triggers and returns accumulated list of people" do
        birthing_unit.get_people(first_time_people_count)
        people = birthing_unit.get_people(second_time_people_count)
        expect(people.length).to eq(first_time_people_count + second_time_people_count)
        expect(birthing_unit.instance_variable_get(:@people).length).to eq(first_time_people_count + second_time_people_count)
      end

      it "list people name value only include Bobs or Bettys" do
        people = birthing_unit.get_people(1)
        people.each do |item|
          expect(%w[Bob Betty].include?(item.name)).to be true
        end
      end
    end

    context "when list people when input less than 1" do
      let(:birthing_unit) { described_class.new }

      it "with people in the list before #get_people then return empty array" do
        birthing_unit.get_people(first_time_people_count)
        people = birthing_unit.get_people(0)
        expect(people.length).to eq(first_time_people_count)

        people = birthing_unit.get_people(-1)
        expect(people.length).to eq(first_time_people_count)
      end

      it "without people in the list before #get_people then return empty array" do
        people = birthing_unit.get_people(0)
        expect(people.length).to eq(0)

        people = birthing_unit.get_people(-1)
        expect(people.length).to eq(0)
      end
    end
  end

  describe "#get_married" do
    it "returns name if last name includes 'test'" do
      birthing_unit = described_class.new
      user = Review::People.new("Jany")
      full_name = birthing_unit.get_married(user, "test case")
      expect(full_name).to eq("Jany")
    end

    context "when returning full name" do
      let(:first_name) { "jany" }

      it "with truncate if name and last name greater than 255 characters" do
        last_name = "mai" * Review::BirthingUnit::MAX_NAME_LENGTH
        birthing_unit = described_class.new
        user = Review::People.new(first_name)
        full_name = birthing_unit.get_married(user, last_name)
        truncated_full_name = "#{first_name} #{last_name}"[0, Review::BirthingUnit::MAX_NAME_LENGTH]
        expect(full_name).to eq(truncated_full_name)
      end

      it "without truncate if name and last name less than or equal to 255 characters" do
        last_name = "mai"
        birthing_unit = described_class.new
        user = Review::People.new(first_name)
        full_name = birthing_unit.get_married(user, last_name)
        expect(full_name).to eq("#{first_name} #{last_name}")
      end
    end
  end

  describe "#get_bobs" do
    context "when older_than_30 is true" do
      it "returns people named Bob with age greater than 30" do
        birthing_unit = described_class.new
        birthing_unit.get_people(2)
        users_older_than_thirty = birthing_unit.send(:get_bobs, true)
        users_older_than_thirty.each do |bob|
          expect(bob.name).to eq("Bob")
          expect(bob.dob).to be <= (DateTime.now - (thirty_years * Helper::DAYS_OF_YEAR))
        end
      end
    end

    context "when older_than_30 is false" do
      it "returns people named Bob" do
        birthing_unit = described_class.new
        birthing_unit.get_people(10)
        users = birthing_unit.send(:get_bobs, false)
        users.each do |bob|
          expect(bob.name).to eq("Bob")
        end
      end
    end
  end
end
