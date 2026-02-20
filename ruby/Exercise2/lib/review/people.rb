module Review
  class People
    @under_16 = DateTime.now - (15 * 365)

    class << self
      def under_16
        @under_16
      end

      private :under_16
    end

    attr_reader :name, :dob

    def initialize(name, dob = nil)
      if dob.nil?
        dob = self.class.send(:under_16)
      end
      @name = name
      @dob = dob
    end
  end
end
