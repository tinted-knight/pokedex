import 'package:json_annotation/json_annotation.dart';

import 'pokemon_item_dto.dart';

part 'pokemon_page_dto.g.dart';

@JsonSerializable()
class PokemonPageDto {
  const PokemonPageDto({
    required this.count,
    required this.next,
    required this.previous,
    required this.results,
  });

  final int count;
  final String? next;
  final String? previous;
  final List<PokemonItemDto> results;

  factory PokemonPageDto.fromJson(Map<String, dynamic> json) =>
      _$PokemonPageDtoFromJson(json);

  Map<String, dynamic> toJson() =>
      _$PokemonPageDtoToJson(this);
}
