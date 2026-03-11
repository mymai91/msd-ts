# frozen_string_literal: true

require_relative "lib/review/people"
require_relative "lib/review/birthing_unit"

puts "### RUN EXCERCISE2: BirthingUnit ###\n"

puts "### Class BirthingUnit ###\n"

birthing_unit = Review::BirthingUnit.new
people = birthing_unit.get_people(5)

people.each do |person|
  puts "Name: #{person.name}, DOB: #{person.dob.strftime('%Y-%m-%d')}"
end

puts "### Class People ###\n"

person = Review::People.new("Jany")

puts "### BirthingUnit get_married ###\n"
puts "### Test case: last name does not include 'test' return full name ###\n"
puts birthing_unit.get_married(person, "MyMai")

puts "### Test case: full name exceeds max length return truncated full name ###\n"
long_last_name = "MAI" * 300
full_name_when_get_married = birthing_unit.get_married(person, long_last_name)
puts full_name_when_get_married
puts "Full name length: #{full_name_when_get_married.length}"

puts "### RUN EXCERCISE2: birthing_unit.get_married ###"
puts "### Test case: last name includes 'test' return person name ###"
puts birthing_unit.get_married(person, "test env")
