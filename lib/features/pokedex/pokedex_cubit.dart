import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pokedex/features/pokedex/pokedex_state.dart';
import 'package:pokedex/models_shared/pokemon_item_model.dart';

class PokedexCubit extends Cubit<PokedexState> {
  PokedexCubit() : super(const PokedexState());

  void selectPokemon(PokemonItemModel pokemon) {
    if (state.selectedPokemon?.id == pokemon.id) return;
    emit(PokedexState(selectedPokemon: pokemon));
  }

  void clearSelection() => emit(const PokedexState());
}
