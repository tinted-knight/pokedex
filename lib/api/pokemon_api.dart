import 'package:dio/dio.dart';
import 'package:pokedex/api/models/pokemon_details_dto.dart';
import 'package:retrofit/retrofit.dart';

import 'models/pokemon_page_dto.dart';

part 'pokemon_api.g.dart';

@RestApi(baseUrl: 'https://pokeapi.co/api/v2/')
abstract class PokemonApi {
  factory PokemonApi(Dio dio, {String? baseUrl}) = _PokemonApi;

  @GET('pokemon')
  Future<PokemonPageDto> getPokemon({
    @Query('limit') int limit = 10,
    @Query('offset') int offset = 0,
  });

  @GET('{url}')
  Future<PokemonPageDto> getPage(
      @Path('url') String url,
      );

  @GET('pokemon/{name}')
  Future<PokemonDetailsDto> getPokemonDetails(
      @Path('name') String name,
      );
}
