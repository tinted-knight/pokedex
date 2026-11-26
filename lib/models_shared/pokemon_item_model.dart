import 'package:pokedex/api/models/pokemon_item_dto.dart';

class PokemonItemModel {
  const PokemonItemModel(this._dto);

  final PokemonItemDto _dto;

  String get name => _dto.name.isEmpty
      ? _dto.name
      : '${_dto.name[0].toUpperCase()}${_dto.name.substring(1)}';

  String get id =>
      Uri.parse(_dto.url).pathSegments
          .where((segment) => segment.isNotEmpty)
          .last;

  String get artworkUrl =>
      'https://raw.githubusercontent.com/'
      'PokeAPI/sprites/master/sprites/pokemon/$id.png';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PokemonItemModel &&
          other.runtimeType == runtimeType &&
          other._dto.name == _dto.name &&
          other._dto.url == _dto.url;

  @override
  int get hashCode => Object.hash(runtimeType, _dto.name, _dto.url);
}
