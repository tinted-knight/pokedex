import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce/hive_ce.dart';
import 'package:pokedex/api/pokemon_api.dart';
import 'package:pokedex/data/pokemon_repository.dart';

void main() {
  late Directory directory;
  late Box<dynamic> box;
  late PokemonRepository repository;
  late PokemonApi api;
  late Map<String, dynamic> response;
  late bool offline;
  late DioException networkError;

  setUp(() async {
    directory = await Directory.systemTemp.createTemp('pokemon_repository_');
    Hive.init(directory.path);
    box = await Hive.openBox('pokemon');
    offline = false;
    response = {
      'count': 40,
      'next': 'https://pokeapi.co/api/v2/pokemon?offset=20&limit=20',
      'previous': null,
      'results': [
        {'name': 'bulbasaur', 'url': 'https://pokeapi.co/api/v2/pokemon/1/'},
      ],
    };
    final dio = Dio();
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          if (offline) {
            networkError = DioException(
              requestOptions: options,
              type: DioExceptionType.connectionError,
            );
            handler.reject(networkError);
          } else {
            handler.resolve(
              Response(
                requestOptions: options,
                data: response,
                statusCode: 200,
              ),
            );
          }
        },
      ),
    );
    api = PokemonApi(dio);
    repository = PokemonRepository(api, box);
  });

  tearDown(() async {
    await Hive.close();
    await directory.delete(recursive: true);
  });

  test(
    'refreshes a page and reads it through either pagination method',
    () async {
      await repository.getPokemon(limit: 20);
      response['results'] = [
        {'name': 'ivysaur', 'url': 'https://pokeapi.co/api/v2/pokemon/2/'},
      ];
      await repository.getPokemon(limit: 20);

      // Reopen the box to verify that the cache survives app restarts.
      await box.close();
      box = await Hive.openBox('pokemon');
      repository = PokemonRepository(api, box);
      offline = true;
      final cached = await repository.getPage(
        'https://pokeapi.co/api/v2/pokemon?offset=0&limit=20',
      );
      expect(cached.results.single.name, 'ivysaur');
      expect(cached.next, response['next']);
    },
  );

  test('keeps pages separate and preserves pagination links', () async {
    final first = await repository.getPokemon(limit: 20);
    response['next'] = null;
    response['previous'] =
        'https://pokeapi.co/api/v2/pokemon?offset=0&limit=20';
    response['results'] = [
      {'name': 'spearow', 'url': 'https://pokeapi.co/api/v2/pokemon/21/'},
    ];
    await repository.getPage(first.next!);
    offline = true;

    final cachedFirst = await repository.getPokemon(limit: 20);
    final cachedSecond = await repository.getPage(cachedFirst.next!);
    expect(cachedFirst.results.single.name, 'bulbasaur');
    expect(cachedSecond.results.single.name, 'spearow');
    expect(cachedSecond.next, isNull);
    expect(cachedSecond.previous, response['previous']);
  });

  test('persists nested pokemon details without Hive adapters', () async {
    response = {
      'id': 1,
      'name': 'bulbasaur',
      'height': 7,
      'weight': 69,
      'base_experience': 64,
      'sprites': {
        'front_default': 'sprite.png',
        'other': {
          'official-artwork': {'front_default': 'artwork.png'},
        },
      },
      'types': [
        {
          'slot': 1,
          'type': {'name': 'grass', 'url': 'type/12/'},
        },
      ],
      'stats': [
        {
          'base_stat': 45,
          'effort': 0,
          'stat': {'name': 'hp', 'url': 'stat/1/'},
        },
      ],
    };
    await repository.getPokemonDetails('bulbasaur');
    offline = true;

    final cached = await repository.getPokemonDetails('bulbasaur');
    expect(cached.sprites.other?.officialArtwork?.frontDefault, 'artwork.png');
    expect(cached.types.single.type.name, 'grass');
    expect(cached.stats.single.baseStat, 45);
  });

  test('rethrows the network error when the page is not cached', () async {
    offline = true;
    await expectLater(
      repository.getPokemon(),
      throwsA(
        isA<DioException>().having(
          (error) => identical(error, networkError),
          'original error',
          isTrue,
        ),
      ),
    );
  });

  test('returns the network response when the cache write fails', () async {
    await box.close();
    final page = await repository.getPokemon();
    expect(page.results.single.name, 'bulbasaur');
  });
}
