# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

Animal.find_or_create_by!(species: 'monkey', age: 3, sex: 'male')
Animal.find_or_create_by!(species: 'squirrel', age: 5, sex: 'female')
Animal.find_or_create_by!(species: 'monkey', age: 1, sex: 'male')
Animal.find_or_create_by!(species: 'monkey', age: 11, sex: 'male')
