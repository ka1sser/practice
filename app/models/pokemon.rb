# practice/app/models/pokemon.rb
class Pokemon < ApplicationRecord
    belongs_to :trainer, optional: true
    has_and_belongs_to_many :abilities
    has_and_belongs_to_many :pokemon_types
    validates :name, presence: true
end
