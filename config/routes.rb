Rails.application.routes.draw do
  resources :pokemon_centers, only: [ :show ] do
    resources :pokemons, only: [ :new, :create ]
  end
  resources :pokemons, only: [ :destroy ]
end

# As a user I can see one Pokemon Center's pokemons
# pokemon_centers#show

# As a user I can add a Pokemon in a Pokemon Center
# pokemon#new -> we have the pokemon center as well
# pokemon#create -> we have the pokemon center as well

# As a user I can delete a Pokemon
# pokemon#destroy
