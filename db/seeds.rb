require 'faker'


20.times do
  restaurant = Restaurant.new(name: Faker::Restaurant.name, city: Faker::Address.city, capacity: rand(100..200))
  restaurant.save!
end
