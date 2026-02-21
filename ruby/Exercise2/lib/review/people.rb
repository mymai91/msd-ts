# frozen_string_literal: true

require "date"
require_relative "../helpers/date_helper"

DEFAULT_AGE_YEARS = 15

module Review

  class People

    include Helper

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
      generate_date_based_on_age(DEFAULT_AGE_YEARS)
    end

  end

end
