# frozen_string_literal: true

require "date"
require_relative "../helpers/date_helper"

module Review

  class BirthingUnit

    include Helper

    MAX_NAME_LENGTH = 255

    attr_reader :people

    # @return Array<Object>
    def initialize
      @people = []
    end

    # get_people
    # @param quantity [Numeric]
    # @return Array<People>
    def get_people(quantity)
      if quantity < 1
        return @people
      end

      quantity.times do |_|
        name = rand(0..1).zero? ? "Bob" : "Betty"

        # Adds new people to the list
        @people << People.new(name, generate_date_based_on_age(rand(18..85)))
      rescue StandardError => e
        raise "Something failed in user creation: #{e.message}"
      end

      @people
    end

    # get_married
    # @param person [People]
    # @param last_name [String]
    # @return [String]
    def get_married(person, last_name)
      if last_name.include?("test")
        return person.name
      end

      full_name = "#{person.name} #{last_name}"

      if full_name.length > MAX_NAME_LENGTH
        full_name[0, MAX_NAME_LENGTH]
      else
        full_name
      end
    end

    private

    # get_bobs
    # @param older_than_thirty [Boolean]
    # @return Array<People>
    def get_bobs(older_than_thirty)
      users = @people.select { |x| x.name == "Bob" }

      if older_than_thirty
        users.select { |x| older_than?(x.dob, 30) }
      else
        users
      end
    end

  end

end
