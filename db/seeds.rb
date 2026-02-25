# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
# On supprime tout pour repartir propre
Restaurant.destroy_all

# On crée 5 restaurants
Restaurant.create!([
  {
    name: "Epicure",
    address: "75008 Paris",
    category: "french",
    phone_number: "0145678901"
  },
  {
    name: "Sushi Shop",
    address: "75001 Paris",
    category: "japanese",
    phone_number: "0156789012"
  },
  {
    name: "La Tagliatella",
    address: "75009 Paris",
    category: "italian",
    phone_number: "0167890123"
  },
  {
    name: "Panda Garden",
    address: "75011 Paris",
    category: "chinese",
    phone_number: "0178901234"
  },
  {
    name: "Moules & Co",
    address: "75015 Paris",
    category: "belgian",
    phone_number: "0189012345"
  }
])

puts "#{Restaurant.count} restaurants créés !"
