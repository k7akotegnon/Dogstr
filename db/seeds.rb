# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

require 'faker'

# Pourquoi : Sécurité pour repartir sur une base propre [4].
Dogsitter.destroy_all
Dog.destroy_all
Stroll.all.destroy_all
City.destroy_all

# 1. Créer des villes
10.times do
  City.create!(city_name: Faker::Address.city)
end

# 2. Créer des promeneurs
10.times do
  Dogsitter.create!(
    name: Faker::Name.first_name,
    city: City.all.sample
  )
end

# 3. Créer des chiens
20.times do
  Dog.create!(
    name: Faker::Creature::Dog.name,
    city: City.all.sample
  )
end

# 4. Créer des promenades (Table de jointure)
40.times do
  # On prend une ville au hasard
  random_city = City.all.sample
  # On prend un promeneur et un chien DE CETTE MÊME VILLE pour que ce soit logique
  stroll = Stroll.create!(
    date: Faker::Time.forward(days: 10, period: :morning),
    city: random_city,
    dogsitter: Dogsitter.where(city: random_city).sample || Dogsitter.all.sample,
    dog: Dog.where(city: random_city).sample || Dog.all.sample
  )
end

puts "Seed de Dogstr terminé !"