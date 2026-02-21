# frozen_string_literal: true

module Helper

  DAYS_OF_YEAR = 365

  # @param years [Numeric]
  # @return [DateTime]
  # @raise [ArgumentError] if years is negative or not a number
  def generate_date_based_on_age(years)
    if !years.is_a?(Numeric) || years.negative?
      raise ArgumentError, "Years is invalid"
    end

    DateTime.now - (years * DAYS_OF_YEAR)
  end

  # @params dob [DateTime]
  # @params age [Numeric]
  # @return [Boolean]
  def older_than?(dob, age)
    dob <= generate_date_based_on_age(age)
  end

end
