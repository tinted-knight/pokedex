// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pokemon_page_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PokemonPageDto _$PokemonPageDtoFromJson(Map<String, dynamic> json) =>
    PokemonPageDto(
      count: (json['count'] as num).toInt(),
      next: json['next'] as String?,
      previous: json['previous'] as String?,
      results: (json['results'] as List<dynamic>)
          .map((e) => PokemonItemDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$PokemonPageDtoToJson(PokemonPageDto instance) =>
    <String, dynamic>{
      'count': instance.count,
      'next': instance.next,
      'previous': instance.previous,
      'results': instance.results,
    };
