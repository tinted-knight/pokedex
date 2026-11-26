import 'package:pokedex/api/models/pokemon_details_dto.dart';
import 'package:pokedex/models_shared/pokemon_type_model.dart';

sealed class PokemonDetailsState {
  const PokemonDetailsState();
}

final class PokemonDetailsStateLoading extends PokemonDetailsState {
  const PokemonDetailsStateLoading();
}

final class PokemonDetailsStateLoaded extends PokemonDetailsState {
  const PokemonDetailsStateLoaded({required this._dto});

  final PokemonDetailsDto _dto;

  String get name =>
      _dto.name.isEmpty ? _dto.name : '${_dto.name[0].toUpperCase()}${_dto.name.substring(1)}';

  int? get baseExperience => _dto.baseExperience;

  int get totalStats => _dto.stats.fold(0, (total, stat) => total + stat.baseStat);

  List<PokemonTypeModel> get types => _dto.types.map(PokemonTypeModel.new).toList();

  List<({String name, int value})> get stats => _dto.stats
      .map(
        (stat) => (
          name: switch (stat.stat.name) {
            'hp' => 'HP',
            'attack' => 'ATK',
            'defense' => 'DEF',
            'special-attack' => 'SpA',
            'special-defense' => 'SpD',
            'speed' => 'SPE',
            final name => name,
          },
          value: stat.baseStat,
        ),
      )
      .toList();

  List<String> get artworkUrls {
    final sprites = _dto.sprites;

    return [
      sprites.frontDefault,
      sprites.other?.officialArtwork?.frontDefault,
      sprites.other?.officialArtwork?.frontShiny,
    ].nonNulls.toList();
  }
}

final class PokemonDetailsStateError extends PokemonDetailsState {
  const PokemonDetailsStateError({required this.error});

  final String error;
}
