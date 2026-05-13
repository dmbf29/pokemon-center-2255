class PokemonCentersController < ApplicationController
  # '/pokemon_centers/ID'
  def show
    @pokemon_center = PokemonCenter.find(params[:id])
  end
end
