import 'package:json_annotation/json_annotation.dart';

part 'pokemon_details_dto.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class PokemonDetailsDto {
  const PokemonDetailsDto({
    required this.id,
    required this.name,
    required this.height,
    required this.weight,
    required this.baseExperience,
    required this.sprites,
    required this.types,
    required this.stats,
  });

  final int id;
  final String name;
  final int height;
  final int weight;
  final int? baseExperience;
  final PokemonSpritesDto sprites;
  final List<PokemonTypeDto> types;
  final List<PokemonStatDto> stats;

  factory PokemonDetailsDto.fromJson(
      Map<String, dynamic> json,
      ) =>
      _$PokemonDetailsDtoFromJson(json);

  Map<String, dynamic> toJson() =>
      _$PokemonDetailsDtoToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.snake)
class PokemonSpritesDto {
  const PokemonSpritesDto({
    required this.frontDefault,
    this.frontShiny,
    this.backDefault,
    this.backShiny,
    this.other,
  });

  final String frontDefault;
  final String? frontShiny;
  final String? backDefault;
  final String? backShiny;
  final PokemonOtherSpritesDto? other;

  factory PokemonSpritesDto.fromJson(
    Map<String, dynamic> json,
  ) => _$PokemonSpritesDtoFromJson(json);

  Map<String, dynamic> toJson() => _$PokemonSpritesDtoToJson(this);
}

@JsonSerializable()
class PokemonOtherSpritesDto {
  const PokemonOtherSpritesDto({
    this.officialArtwork,
    this.home,
  });

  @JsonKey(name: 'official-artwork')
  final PokemonArtworkDto? officialArtwork;

  final PokemonArtworkDto? home;

  factory PokemonOtherSpritesDto.fromJson(
    Map<String, dynamic> json,
  ) => _$PokemonOtherSpritesDtoFromJson(json);

  Map<String, dynamic> toJson() => _$PokemonOtherSpritesDtoToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.snake)
class PokemonArtworkDto {
  const PokemonArtworkDto({
    this.frontDefault,
    this.frontShiny,
  });

  final String? frontDefault;
  final String? frontShiny;

  factory PokemonArtworkDto.fromJson(
    Map<String, dynamic> json,
  ) => _$PokemonArtworkDtoFromJson(json);

  Map<String, dynamic> toJson() => _$PokemonArtworkDtoToJson(this);
}

@JsonSerializable()
class PokemonTypeDto {
  const PokemonTypeDto({
    required this.slot,
    required this.type,
  });

  final int slot;
  final NamedResourceDto type;

  factory PokemonTypeDto.fromJson(
    Map<String, dynamic> json,
  ) => _$PokemonTypeDtoFromJson(json);

  Map<String, dynamic> toJson() => _$PokemonTypeDtoToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.snake)
class PokemonStatDto {
  const PokemonStatDto({
    required this.baseStat,
    required this.effort,
    required this.stat,
  });

  final int baseStat;
  final int effort;
  final NamedResourceDto stat;

  factory PokemonStatDto.fromJson(
      Map<String, dynamic> json,
      ) =>
      _$PokemonStatDtoFromJson(json);

  Map<String, dynamic> toJson() =>
      _$PokemonStatDtoToJson(this);
}

@JsonSerializable()
class NamedResourceDto {
  const NamedResourceDto({
    required this.name,
    required this.url,
  });

  final String name;
  final String url;

  factory NamedResourceDto.fromJson(
      Map<String, dynamic> json,
      ) =>
      _$NamedResourceDtoFromJson(json);

  Map<String, dynamic> toJson() =>
      _$NamedResourceDtoToJson(this);
}
