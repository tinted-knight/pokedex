import 'package:pokedex/models_shared/pokemon_item_model.dart';

class PokedexState {
  const PokedexState({this.selectedPokemon});

  final PokemonItemModel? selectedPokemon;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PokedexState &&
          other.runtimeType == runtimeType &&
          other.selectedPokemon == selectedPokemon;

  @override
  int get hashCode => Object.hash(runtimeType, selectedPokemon);
}
