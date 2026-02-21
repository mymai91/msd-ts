require 'date'

module Review
  class People
    DEFAULT_AGE_YEARS = 15
    DAYS_OF_YEAR = 365
   
    attr_reader :name, :dob

    def initialize(name, dob = nil)
      if dob.nil?
        dob = default_under_16_dob
      end
      @name = name
      @dob = dob
    end

    private

    def default_under_16_dob
      DateTime.now - (DEFAULT_AGE_YEARS * DAYS_OF_YEAR)
    end
  end
end
