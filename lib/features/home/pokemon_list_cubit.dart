import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pokedex/data/pokemon_repository.dart';
import 'package:pokedex/models_shared/pokemon_item_model.dart';
import 'package:pokedex/features/home/pokemon_list_state.dart';

class PokemonListCubit(
  super.initialState, {
  required final PokemonRepository _repository,
}) extends Cubit<PokemonListState> {
  Future<void> load() async {
    emit(state.copyWith(isLoading: true, error: null));

    try {
      final response = await _repository.getPokemon(limit: 20, offset: 0);
      emit(
        state.copyWith(
          isLoading: false,
          items: response.results.map(PokemonItemModel.new).toList(),
          nextUrl: response.next,
        ),
      );
    } catch (_) {
      emit(state.copyWith(isLoading: false, error: 'Failed to load Pokémon.'));
    }
  }

  Future<void> loadNextPage() async {
    if (state.isLoading || !state.hasMore) return;

    final nextPageUrl = state.nextUrl!;

    emit(
      state.copyWith(
        isLoading: true,
        error: null,
      ),
    );

    try {
      final response = await _repository.getPage(nextPageUrl);

      emit(
        state.copyWith(
          items: [
            ...state.items,
            ...response.results.map(PokemonItemModel.new),
          ],
          nextUrl: response.next,
          isLoading: false,
        ),
      );
    } catch (_) {
      emit(state.copyWith(isLoading: false, error: 'Failed to load Pokémon.'));
    }
  }
}
