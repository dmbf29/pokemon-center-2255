class PokemonsController < ApplicationController
  # '/pokemon_centers/1/pokemons/new'
  def new
    # this is a place for the form
    @pokemon = Pokemon.new
    @pokemon_center = PokemonCenter.find(params[:pokemon_center_id])
  end

  # triggered by the form on the new page
  # '/pokemon_centers/1/pokemons
  def create
    @pokemon = Pokemon.new(pokemon_params)
    @pokemon_center = PokemonCenter.find(params[:pokemon_center_id])
    @pokemon.pokemon_center = @pokemon_center
    if @pokemon.save
      redirect_to pokemon_center_path(@pokemon_center)
    else
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    @pokemon = Pokemon.find(params[:id])
    @pokemon.destroy
    redirect_to pokemon_center_path(@pokemon.pokemon_center), status: :see_other
  end

  private

  def pokemon_params
    params.require(:pokemon).permit(:name, :element, :image_url)
  end
end
