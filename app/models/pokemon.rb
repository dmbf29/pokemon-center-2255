class Pokemon < ApplicationRecord
  belongs_to :pokemon_center # pikachu.pokemon_center
  validates :name, presence: true
end
