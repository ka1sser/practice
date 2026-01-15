# practice/app/models/pokemon_type.rb
class PokemonType < ApplicationRecord
    has_and_belongs_to_many :pokemons
end
