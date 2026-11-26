// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pokemon_details_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PokemonDetailsDto _$PokemonDetailsDtoFromJson(Map<String, dynamic> json) =>
    PokemonDetailsDto(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      height: (json['height'] as num).toInt(),
      weight: (json['weight'] as num).toInt(),
      baseExperience: (json['base_experience'] as num?)?.toInt(),
      sprites: PokemonSpritesDto.fromJson(
        json['sprites'] as Map<String, dynamic>,
      ),
      types: (json['types'] as List<dynamic>)
          .map((e) => PokemonTypeDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      stats: (json['stats'] as List<dynamic>)
          .map((e) => PokemonStatDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$PokemonDetailsDtoToJson(PokemonDetailsDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'height': instance.height,
      'weight': instance.weight,
      'base_experience': instance.baseExperience,
      'sprites': instance.sprites,
      'types': instance.types,
      'stats': instance.stats,
    };

PokemonSpritesDto _$PokemonSpritesDtoFromJson(Map<String, dynamic> json) =>
    PokemonSpritesDto(
      frontDefault: json['front_default'] as String,
      frontShiny: json['front_shiny'] as String?,
      backDefault: json['back_default'] as String?,
      backShiny: json['back_shiny'] as String?,
      other: json['other'] == null
          ? null
          : PokemonOtherSpritesDto.fromJson(
              json['other'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$PokemonSpritesDtoToJson(PokemonSpritesDto instance) =>
    <String, dynamic>{
      'front_default': instance.frontDefault,
      'front_shiny': instance.frontShiny,
      'back_default': instance.backDefault,
      'back_shiny': instance.backShiny,
      'other': instance.other,
    };

PokemonOtherSpritesDto _$PokemonOtherSpritesDtoFromJson(
  Map<String, dynamic> json,
) => PokemonOtherSpritesDto(
  officialArtwork: json['official-artwork'] == null
      ? null
      : PokemonArtworkDto.fromJson(
          json['official-artwork'] as Map<String, dynamic>,
        ),
  home: json['home'] == null
      ? null
      : PokemonArtworkDto.fromJson(json['home'] as Map<String, dynamic>),
);

Map<String, dynamic> _$PokemonOtherSpritesDtoToJson(
  PokemonOtherSpritesDto instance,
) => <String, dynamic>{
  'official-artwork': instance.officialArtwork,
  'home': instance.home,
};

PokemonArtworkDto _$PokemonArtworkDtoFromJson(Map<String, dynamic> json) =>
    PokemonArtworkDto(
      frontDefault: json['front_default'] as String?,
      frontShiny: json['front_shiny'] as String?,
    );

Map<String, dynamic> _$PokemonArtworkDtoToJson(PokemonArtworkDto instance) =>
    <String, dynamic>{
      'front_default': instance.frontDefault,
      'front_shiny': instance.frontShiny,
    };

PokemonTypeDto _$PokemonTypeDtoFromJson(Map<String, dynamic> json) =>
    PokemonTypeDto(
      slot: (json['slot'] as num).toInt(),
      type: NamedResourceDto.fromJson(json['type'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$PokemonTypeDtoToJson(PokemonTypeDto instance) =>
    <String, dynamic>{'slot': instance.slot, 'type': instance.type};

PokemonStatDto _$PokemonStatDtoFromJson(Map<String, dynamic> json) =>
    PokemonStatDto(
      baseStat: (json['base_stat'] as num).toInt(),
      effort: (json['effort'] as num).toInt(),
      stat: NamedResourceDto.fromJson(json['stat'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$PokemonStatDtoToJson(PokemonStatDto instance) =>
    <String, dynamic>{
      'base_stat': instance.baseStat,
      'effort': instance.effort,
      'stat': instance.stat,
    };

NamedResourceDto _$NamedResourceDtoFromJson(Map<String, dynamic> json) =>
    NamedResourceDto(name: json['name'] as String, url: json['url'] as String);

Map<String, dynamic> _$NamedResourceDtoToJson(NamedResourceDto instance) =>
    <String, dynamic>{'name': instance.name, 'url': instance.url};
