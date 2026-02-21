require 'date'

module Review
  class BirthingUnit
    DAYS_OF_YEAR = 365
    attr_reader :people

    # @return Array<Object>
    def initialize
      @people = []
    end

    # get_people
    # @param i
    # @return Array<People>
    def get_people(i)
      if i < 1
        return @people
      end
      i.times do |_|
        begin
          name = rand(0..1) == 0 ? "Bob" : "Betty"

          # Adds new people to the list
          @people << People.new(name, generate_random_dob(rand(18..85)))
        rescue => e
          raise "Something failed in user creation: #{e.message}"
        end
      end

      @people
    end

    private

    # @param years [Numeric]
    # @return [DateTime]
    # @raise [ArgumentError] if years is negative or not a number
    def generate_random_dob(years)
      if !years.is_a?(Numeric) || years < 0
        raise ArgumentError, "years is invalid"
      end

      DateTime.now - (years * DAYS_OF_YEAR)
    end

  end
end