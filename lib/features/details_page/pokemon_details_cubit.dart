import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pokedex/data/pokemon_repository.dart';
import 'package:pokedex/features/details_page/pokemon_details_state.dart';

class PokemonDetailsCubit(
  super.initialState, {
  required final PokemonRepository _repository,
  required final String name,
}) extends Cubit<PokemonDetailsState> {
  Future<void> load() async {
    emit(const PokemonDetailsStateLoading());

    try {
      final pokemon = await _repository.getPokemonDetails(name);
      if (isClosed) return;
      emit(PokemonDetailsStateLoaded(dto: pokemon));
    } catch (_) {
      if (isClosed) return;
      emit(
        const PokemonDetailsStateError(
          error: 'Failed to load Pokémon.',
        ),
      );
    }
  }
}
