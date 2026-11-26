import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:hive_ce/hive_ce.dart';
import 'package:pokedex/api/models/pokemon_details_dto.dart';
import 'package:pokedex/api/models/pokemon_page_dto.dart';
import 'package:pokedex/api/pokemon_api.dart';

class PokemonRepository {
  PokemonRepository(this._api, this.box);

  final PokemonApi _api;
  final Box<dynamic> box;

  Future<PokemonPageDto> getPokemon({int limit = 10, int offset = 0}) {
    return _getWithCache(
      key: 'page:$limit:$offset',
      request: () => _api.getPokemon(limit: limit, offset: offset),
      fromJson: PokemonPageDto.fromJson,
      toJson: (page) => page.toJson(),
    );
  }

  Future<PokemonPageDto> getPage(String url) {
    final query = Uri.parse(url).queryParameters;
    final limit = int.parse(query['limit'] ?? '20');
    final offset = int.parse(query['offset'] ?? '0');

    return _getWithCache(
      key: 'page:$limit:$offset',
      request: () => _api.getPage(url),
      fromJson: PokemonPageDto.fromJson,
      toJson: (page) => page.toJson(),
    );
  }

  Future<PokemonDetailsDto> getPokemonDetails(String name) {
    return _getWithCache(
      key: 'details:$name',
      request: () => _api.getPokemonDetails(name),
      fromJson: PokemonDetailsDto.fromJson,
      toJson: (pokemon) => pokemon.toJson(),
    );
  }

  Future<T> _getWithCache<T>({
    required String key,
    required Future<T> Function() request,
    required T Function(Map<String, dynamic>) fromJson,
    required Map<String, dynamic> Function(T) toJson,
  }) async {
    final T result;
    try {
      result = await request();
    } on DioException {
      final cached = box.get(key) as String?;
      if (cached == null) rethrow;

      return fromJson(jsonDecode(cached) as Map<String, dynamic>);
    }

    try {
      await box.put(key, jsonEncode(toJson(result)));
    } catch (_) {
      // A cache write failure should not discard a successful API response.
    }

    return result;
  }
}
