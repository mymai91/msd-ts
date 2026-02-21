require "spec_helper"

RSpec.describe Review::BirthingUnit do
  DAYS_OF_YEAR = 365
  THIRTY_YEARS = 30
  FIRST_TIME_PEOPLE_COUNT = 1
  SECOND_TIME_PEOPLE_COUNT = 2

  describe "#initialize" do
    it "initializes with an empty list of people" do
      birthing_unit = Review::BirthingUnit.new
      expect(birthing_unit.instance_variable_get(:@people).length).to eq(0)
    end
  end

  describe "#get_people" do
    context "when input is greater than 0" do
      birthing_unit = Review::BirthingUnit.new

      it "first time triggers and returns list of people" do
        people = birthing_unit.get_people(FIRST_TIME_PEOPLE_COUNT)
        expect(people.length).to eq(FIRST_TIME_PEOPLE_COUNT)
        expect(birthing_unit.instance_variable_get(:@people).length).to eq(FIRST_TIME_PEOPLE_COUNT)
      end

      it "subsequent time triggers and returns accumulated list of people" do
        people = birthing_unit.get_people(SECOND_TIME_PEOPLE_COUNT)
        expect(people.length).to eq(FIRST_TIME_PEOPLE_COUNT + SECOND_TIME_PEOPLE_COUNT)
        expect(birthing_unit.instance_variable_get(:@people).length).to eq(FIRST_TIME_PEOPLE_COUNT + SECOND_TIME_PEOPLE_COUNT)
      end

      it "list people name value only include Bobs or Bettys" do
        people = birthing_unit.get_people(1)
        people.each do |item|
          expect(["Bob", "Betty"].include?(item.name)).to be true
        end
      end
    end

    context "list people when input less than 1" do
      let(:birthing_unit) { Review::BirthingUnit.new }

      it "with people in the list before #get_people then return empty array" do
        existing_people = birthing_unit.get_people(FIRST_TIME_PEOPLE_COUNT)
        people = birthing_unit.get_people(0)
        expect(people.length).to eq(FIRST_TIME_PEOPLE_COUNT)

        people = birthing_unit.get_people(-1)
        expect(people.length).to eq(FIRST_TIME_PEOPLE_COUNT)
      end

      it "without people in the list before #get_people then return empty array" do
        people = birthing_unit.get_people(0)
        expect(people.length).to eq(0)

        people = birthing_unit.get_people(-1)
        expect(people.length).to eq(0)
      end
    end
  end

  describe.skip "#get_married" do

    it "returns name if last name includes 'test'" do
      birthing_unit = Review::BirthingUnit.new
      user = Review::People.new("Jany")
      full_name = birthing_unit.get_married(user, "test case")
      expect(full_name).to eq("Jany")
    end

    context "return full name" do
      MAX_NAME_LENGTH = 255
      first_name = "jany"

      it "with truncate if name and last name greater than 255 characters" do
        last_name = "mai" * MAX_NAME_LENGTH
        birthing_unit = Review::BirthingUnit.new
        user = Review::People.new(first_name)
        full_name = birthing_unit.get_married(user, last_name)
        truncated_full_name = "#{first_name} #{last_name}"[0, MAX_NAME_LENGTH]
        expect(full_name).to eq(truncated_full_name)
      end
      
      it "without truncate if name and last name less than or equal to 255 characters" do
        last_name = "mai" 
        birthing_unit = Review::BirthingUnit.new
        user = Review::People.new(first_name)
        full_name = birthing_unit.get_married(user, last_name)
        expect(full_name).to eq("#{first_name} #{last_name}")
      end
    end
  end

  describe.skip "#get_bobs" do
    context "when older_than_30 is true" do
      it "returns people named Bob with age greater than 30" do
        birthing_unit = Review::BirthingUnit.new
        people = birthing_unit.get_people(2)
        bobs_older_than_30 = birthing_unit.send(:get_bobs, true)
        bobs_older_than_30.each do |bob|
          expect(bob.name).to eq("Bob")
          expect(bob.dob).to be <= (DateTime.now - (THIRTY_YEARS * DAYS_OF_YEAR))
        end
      end

    end
    context "when older_than_30 is false" do
      it "returns people named Bob" do
        birthing_unit = Review::BirthingUnit.new
        people = birthing_unit.get_people(10)
        bobs = birthing_unit.send(:get_bobs, false)
        bobs.each do |bob|
          expect(bob.name).to eq("Bob")
        end
      end
    end
  end

  describe "#generate_random_dob" do
    let(:birthing_unit) { Review::BirthingUnit.new }
    it "returns DateTime for valid years input" do
      dob = birthing_unit.send(:generate_random_dob, 25)
      expect(dob).to be_a(DateTime)
      expect(dob).to be <= DateTime.now
    end

    context "when input is invalid" do
      it "raises ArgumentError for negative years input" do
        expect { birthing_unit.send(:generate_random_dob, -5) }.to raise_error(ArgumentError, "years is invalid")
      end

      it "raises ArgumentError for non-numeric years input" do
        expect { birthing_unit.send(:generate_random_dob, "twenty") }.to raise_error(ArgumentError, "years is invalid")
      end
    end
  end
end