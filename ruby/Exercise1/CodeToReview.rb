require 'date'

module Review
  # class People should use 2 spaces for indentation instead of 4
    class People
    # Variable name @under_16 is confusing. It stores a Date and below it is calling when dob is nil, consider renaming it with another name. My suggestion is default_under_16_dob
    # You declared @under_16 as an instance variable, so value will be frozen with DateTime.now when class is first loaded. Is it your intention?
    # DateTime.now - (time * 365) is using many times, consider to create a method avoid code duplication.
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
        # Declared under_16 is private method and try to retrieve it with initialize method it is making code more complex.
        dob = self.class.send(:under_16)
      end
      @name = name
      @dob = dob
    end
  end

  class BirthingUnit
    # MaxItemsToRetrieve
    def initialize
      @people = []
    end

    # GetPeoples
    # @param j
    # @return Array<Object>
    def get_people(i)
      i.times do |j|
        begin
          # Creates a dandon Name
          name = ""
          if rand(0..1) == 0
            name = "Bob"
          else
            name = "Betty"
          end
          # Adds new people to the list
          @people << People.new(name, DateTime.now - (rand(18..85) * 356))
        rescue => e
          # Dont think this should ever happen
          raise "Something failed in user creation"
        end
      end
      @people
    end

    private

    def get_bobs(older_than_30)
      older_than_30 ? @people.select { |x| x.name == "Bob" && x.dob >= (DateTime.now - (30 * 356)) } : @people.select { |x| x.name == "Bob" }
    end

    public

    def get_married(p, last_name)
      return p.name if last_name.include?("test")
      
      if (p.name.length + last_name).length > 255
        (p.name + " " + last_name)[0, 255]
      end

      p.name + " " + last_name 
    end
  end
end
