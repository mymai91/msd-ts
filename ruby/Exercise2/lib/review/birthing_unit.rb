require 'date'

module Review
  class BirthingUnit
    DAYS_OF_YEAR = 365
    MAX_NAME_LENGTH = 255

    attr_reader :people

    # @return Array<Object>
    def initialize
      @people = []
    end

    # get_people
    # @param i [Numeric]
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

    # get_married
    # @param p [People]
    # @param last_name [String]
    # @return [String]
    def get_married(p, last_name)

      if last_name.include?("test")
        return p.name
      end

      full_name = "#{p.name} #{last_name}"

      if full_name.length > MAX_NAME_LENGTH 
        full_name[0, MAX_NAME_LENGTH] 
      else 
        full_name
      end
    end

    private

    # @param years [Numeric]
    # @return [DateTime]
    # @raise [ArgumentError] if years is negative or not a number
    def generate_random_dob(years)
      if !years.is_a?(Numeric) || years < 0
        raise ArgumentError, "Years is invalid"
      end

      DateTime.now - (years * DAYS_OF_YEAR)
    end

    # get_bobs
    # @param older_than_30 [Boolean]
    # @return Array<People>
    def get_bobs(older_than_30)
      users = @people.select { |x| x.name == "Bob" }

      if older_than_30
        users.select { |x| is_older_than?(x.dob, 30) }
      else
        users
      end
    end

    # # @params dob [DateTime]
    # # @params years [Numeric]
    # # @return [Boolean]
    def is_older_than?(dob, years)
      dob <= under_years_dob(years)
    end

    # @params years [Numeric]
    # @return [DateTime]
    def under_years_dob(years)
      DateTime.now - (years * DAYS_OF_YEAR)
    end
  end
end