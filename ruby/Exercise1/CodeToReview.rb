require 'date'

module Review
  # class People should use 2 spaces for indentation instead of 4
    class People
    # Variable name @under_16 is confusing. It stores a Date and below it is calling when dob is nil, consider renaming it with another name. My suggestion is default_under_16_dob
    # You declared @under_16 as an instance variable, so value will be frozen with DateTime.now when class is first loaded. Is it your intention?
    # DateTime.now - (time_range * 365) is using many times, consider to create a method avoid code duplication.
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

  # Class name is BirthingUnit but there is no method relate to birth
  class BirthingUnit
    # MaxItemsToRetrieve
    def initialize
      @people = []
    end

    # 1. GetPeoples => typo, should be get_people
    # GetPeoples
    # 2. Param i instead of j
    # @param j
    # 3. Return People Array should use @return Array<People> instead of @return Array<Object>
    # @return Array<Object>
    # 4. The purpose of this method is append people to the list but function name is get_people.
    # 5. Let's say, you get_people(5) but the peple add to the list, and it return the whole list, not just 5 pax. Can you double check if this is the expected behavior?

    def get_people(i)
      # j is defined in loop but not used, you can use _ 
      i.times do |j|
        begin
          # 1. You mean create random name instead of dandon name?
          # Creates a random Name
          # 2. Write the condition in short way
          # name = rand(0..1) == 0 ? "Bob" : "Betty"
          name = ""
          if rand(0..1) == 0
            name = "Bob"
          else
            name = "Betty"
          end
          # Adds new people to the list
          # Is there any reason to use * 356 instead of 365
          # DateTime.now - (time_range * 365) is using many times => create a method avoid code duplication.
          @people << People.new(name, DateTime.now - (rand(18..85) * 356))
        rescue => e
          # Do we have a standard error code list? 
          # If yes, we should follow it.
          # If not, include the original error message for easier debugging.
          # Dont think this should ever happen
          raise "Something failed in user creation"
        end
      end
      # The last line of method is return value, so you don't need to return @people
      @people
    end

    # Private method should be defined at the end of class.
    private

    # private method but it is not calling within in class? It might be redundant. Can you double check?
    # get_bobs is not meaningful method name
    def get_bobs(older_than_30)
      # 1. `older_than_30` is used as a boolean flag — is this the right approach? Did you forget to create a method to check if the person > 30 years old?
      # 2. `DateTime.now - (30 * 365)` is duplicated across the module Review. You can create a method to avoid code duplication.
      # 3. You are using 356 instead of 365, is there any reason for that?
      older_than_30 ? @people.select { |x| x.name == "Bob" && x.dob >= (DateTime.now - (30 * 356)) } : @people.select { |x| x.name == "Bob" }
    end

    # Default of all the methods is public, don't need to declare it again.
    public

    def get_married(p, last_name)
      # Is it for test env or dev env?
      # If that the reason, you can check the env with ENV['ENVIRONMENT'] instead of check the last name
      return p.name if last_name.include?("test")
      
      # 1. p.name.length + last_name will create a bug => String can't be coerced into Integer.
      # length of name return an integer, last_name is a string. You can't add them together.
      # 2. Define 255 as a constant to avoid overriding
      # 3. I guess you want to to check the full name length should be less than 255, so you can create a method to return boolean for make code readable
      if (p.name.length + last_name).length > 255
        # 1. you can write full_name = ("#{p.name} #{last_name}")[0, 255] don't need to use + 
        # 2. p.name + " " + last_name is used twice in this method
        # you can do full_name = "#{p.name} #{last_name}" then add condition to truncate if full name > 255
        # 3. missing return here, or if you don't want return you need to add if else to make the last line of code is the return value.
        # Otherwise it will always return p.name + " " + last_name even if the length > 255
        (p.name + " " + last_name)[0, 255]
      end

      p.name + " " + last_name 
    end
  end
end

# REFLECTION

## I. Code smell base on priority

# 1. Create bug in get_married:
# * p.name.length + last_name will create a bug. Error thrown: String can't be coerced into Integer.
# * In condition (p.name.length + last_name).length > 255, missing return statement => truncate name will won't work.
# 2. Not follow DRY (Don't Repeat Yourself) principle: 
# * DateTime.now - (time_range * 365) is using many times, consider to create a method avoid code duplication.
# * p.name + " " + last_name is using twice in get_married method, consider to create a variable to store full name.
# 3. get_bobs is defined in class BirthingUnit as a private method but it is not used anywhere in the class.
# 4. under_16 is defined in People as private method but it is called in the initialize method using send.

## II. QUESTIONS
# Can you clarify your intention regarding @under_16? Is there any reason for using .send to call private method?
# Is there any reason to use * 356 instead of 365 when using DateTime.now - (rand(18..85) * 356)?
# Why are you combining the length of the name (a integer) with the last_name (a string) and then comparing the result to 255?
# `get_bobs` is private but never called in BirthingUnit — Are you using it elsewhere via send or in another way? Can you double check?
# Why does last_name include "test", is this meant for test env or dev env? 