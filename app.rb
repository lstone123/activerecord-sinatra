require_relative "config/application"
require "sinatra"
require "sinatra/reloader"
require "sinatra/activerecord"
require 'pry-byebug'

# as a user I can see all the restaurants
get "/" do
  # method to get all the restaurants from the DB
  @restaurants = Restaurant.all # all our restaurants (aka resources)
  # send those to the view (render the views/index.erb view)
  erb :index
end

# as a user I can see the details of one restaurant
get '/restaurants/:id' do # the :id means that this data is DYNAMIC - could be any number or character afterwards!
  # binding.pry # we use this to show for the params hash
  id = params[:id] # params is a hash that allows you to access information from the URL
  @restaurant = Restaurant.find(id) # method to get one restaurant from the DB
  # send that restaurant to the view (render the views/show.erb view)
  erb :show
end

# MVC RECAP

# MODEL - real life object
# VIEW - user interface
# CONTROLLER - conductor / middle man

# app.rb file is acting like our CONTROLLER & our ROUTER

# ROUTER:
# in cookbook & food delivery: press 1 to see all restaurants
# in sinatra app: type in "/" (ie no additional path after the base url in browser) to see all restaurants
