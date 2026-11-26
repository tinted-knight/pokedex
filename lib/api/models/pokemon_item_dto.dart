import 'package:json_annotation/json_annotation.dart';

part 'pokemon_item_dto.g.dart';

@JsonSerializable()
class PokemonItemDto {
  const PokemonItemDto({
    required this.name,
    required this.url,
  });

  final String name;
  final String url;

  factory PokemonItemDto.fromJson(Map<String, dynamic> json) =>
      _$PokemonItemDtoFromJson(json);

  Map<String, dynamic> toJson() =>
      _$PokemonItemDtoToJson(this);
}
