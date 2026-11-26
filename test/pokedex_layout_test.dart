import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pokedex/api/models/pokemon_details_dto.dart';
import 'package:pokedex/api/models/pokemon_item_dto.dart';
import 'package:pokedex/api/models/pokemon_page_dto.dart';
import 'package:pokedex/data/pokemon_repository.dart';
import 'package:pokedex/features/details_page/pokemon_details_cubit.dart';
import 'package:pokedex/features/details_page/pokemon_details_page.dart';
import 'package:pokedex/features/details_page/pokemon_details_state.dart';
import 'package:pokedex/features/pokedex/pokedex_page.dart';
import 'package:pokedex/features/pokedex/pokedex_cubit.dart';
import 'package:pokedex/models_shared/pokemon_item_model.dart';
import 'package:pokedex/features/home/pokemon_list_cubit.dart';
import 'package:pokedex/features/home/pokemon_list_page.dart';
import 'package:pokedex/features/home/pokemon_list_state.dart';
import 'package:pokedex/theme/pokemon_theme.dart';

void main() {
  testWidgets('fills a tall list and keeps its items when a page needs retry', (
    tester,
  ) async {
    final app = _TestApp(
      listState: PokemonListState(
        items: _items.take(20).toList(),
        nextUrl: 'page2',
      ),
    );
    final requests = <String>[];
    app.testRepository.onGetPage = (url) async {
      requests.add(url);
      if (requests.length == 1) throw StateError('Offline');
      return const PokemonPageDto(
        count: 21,
        next: null,
        previous: null,
        results: [
          PokemonItemDto(
            name: 'pokemon18',
            url: 'https://pokeapi.co/api/v2/pokemon/118/',
          ),
        ],
      );
    };

    await app.pump(tester, const Size(1000, 600));
    await tester.pumpAndSettle();
    expect(requests, isEmpty);

    await tester.binding.setSurfaceSize(const Size(1000, 1600));
    await tester.pumpAndSettle();
    expect(requests, ['page2']);
    expect(find.text('Pikachu'), findsOneWidget);
    expect(find.text('Failed to load Pokémon.'), findsNothing);
    expect(find.text('Retry'), findsNothing);
    expect(find.byType(CircularProgressIndicator), findsNothing);

    await tester.binding.setSurfaceSize(const Size(1000, 600));
    await tester.pumpAndSettle();
    expect(requests, ['page2']);
    await tester.drag(find.byType(ListView), const Offset(0, -1400));
    await tester.pumpAndSettle();
    expect(requests, ['page2', 'page2']);
    expect(app.listCubit.state.items.first.name, 'Pikachu');
    expect(find.text('Pokemon18'), findsOneWidget);
    expect(find.text('Retry'), findsNothing);
  });

  testWidgets('keeps list data and remembers scroll offset across layouts', (
    tester,
  ) async {
    final app = _TestApp();
    await app.pump(tester, const Size(899, 400));
    final listState = app.listCubit.state;
    final list = find.descendant(
      of: find.byType(PokemonListPage),
      matching: find.byType(ListView),
    );
    await tester.drag(list, const Offset(0, -240));
    await tester.pumpAndSettle();
    final scrollOffset = app.scrollOffset(tester);
    expect(scrollOffset, greaterThan(0));
    expect(find.text('Select a Pokémon'), findsNothing);

    await tester.binding.setSurfaceSize(const Size(900, 600));
    await tester.pumpAndSettle();
    expect(find.text('Select a Pokémon'), findsOneWidget);
    expect(app.scrollOffset(tester), closeTo(scrollOffset, 0.5));
    expect(app.listCubit.state, same(listState));

    await tester.binding.setSurfaceSize(const Size(400, 800));
    await tester.pumpAndSettle();
    expect(find.text('Select a Pokémon'), findsNothing);
    expect(app.scrollOffset(tester), closeTo(scrollOffset, 0.5));
    expect(app.listCubit.state, same(listState));
    expect(tester.takeException(), isNull);
  });

  testWidgets('animates narrow navigation and keeps details when resizing', (
    tester,
  ) async {
    final app = _TestApp();
    await app.pump(tester, const Size(400, 800));
    await app.select(tester, 'pikachu');
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    final route = ModalRoute.of(
      tester.element(find.byType(PokemonDetailsView)),
    )!;
    expect(route.animation!.status, AnimationStatus.forward);
    await tester.pumpAndSettle();
    expect(app.pages(tester).length, 2);
    final detailsCubit = app.detailsCubit(tester);
    expect(detailsCubit.state, isA<PokemonDetailsStateLoaded>());

    await tester.binding.setSurfaceSize(const Size(1000, 600));
    await tester.pumpAndSettle();
    expect(app.pages(tester).length, 1);
    expect(find.byType(PokemonListPage), findsOneWidget);
    expect(app.detailsCubit(tester), same(detailsCubit));
    expect(app.testRepository.requests, 1);

    await app.select(tester, 'bulbasaur');
    await tester.pumpAndSettle();
    expect(app.pages(tester).length, 1);
    expect(
      ModalRoute.of(tester.element(find.byType(PokemonDetailsView))),
      same(route),
    );
    expect(app.testRepository.requests, 2);
    final secondCubit = app.detailsCubit(tester);
    expect(secondCubit, isNot(same(detailsCubit)));
    expect(detailsCubit.isClosed, isTrue);

    await tester.binding.setSurfaceSize(const Size(400, 800));
    await tester.pumpAndSettle();
    expect(app.pages(tester).length, 2);
    expect(app.detailsCubit(tester), same(secondCubit));
    expect(app.testRepository.requests, 2);
    expect(find.byType(BackButton), findsOneWidget);
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(app.pages(tester).length, 1);
    expect(find.byType(PokemonDetailsPage), findsNothing);
    expect(secondCubit.isClosed, isTrue);
    expect(
      tester
          .element(find.byType(PokedexView))
          .read<PokedexCubit>()
          .state
          .selectedPokemon,
      isNull,
    );
    expect(find.text('Pikachu'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'updates the same wide page and supports system back after narrowing',
    (tester) async {
      final app = _TestApp();
      await app.pump(tester, const Size(1000, 600));
      await app.select(tester, 'pikachu');
      await tester.pumpAndSettle();
      final route = ModalRoute.of(
        tester.element(find.byType(PokemonDetailsView)),
      )!;
      expect(app.pages(tester).length, 1);
      expect(find.byType(BackButton), findsNothing);

      final firstCubit = app.detailsCubit(tester);
      await app.select(tester, 'pikachu');
      await tester.pumpAndSettle();
      expect(app.detailsCubit(tester), same(firstCubit));
      expect(app.testRepository.requests, 1);

      await app.select(tester, 'bulbasaur');
      await tester.pumpAndSettle();
      expect(app.pages(tester).length, 1);
      expect(
        ModalRoute.of(tester.element(find.byType(PokemonDetailsView))),
        same(route),
      );
      final detailsCubit = app.detailsCubit(tester);
      expect(app.testRepository.requests, 2);

      await tester.binding.setSurfaceSize(const Size(400, 800));
      await tester.pumpAndSettle();
      expect(app.pages(tester).length, 2);
      expect(find.byType(BackButton), findsOneWidget);
      expect(app.detailsCubit(tester), same(detailsCubit));
      expect(app.testRepository.requests, 2);

      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(app.pages(tester).length, 1);
      expect(find.byType(PokemonDetailsPage), findsNothing);
      expect(find.text('Pikachu'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );
}

class _TestApp {
  _TestApp({PokemonListState? listState})
    : initialState = listState ?? PokemonListState(items: _items);

  final PokemonListState initialState;
  final testRepository = _PokemonTestRepository();
  late final listCubit = PokemonListCubit(
    initialState,
    repository: testRepository,
  );

  Future<void> pump(WidgetTester tester, Size size) async {
    addTearDown(listCubit.close);
    addTearDown(() => tester.binding.setSurfaceSize(null));
    // Preload decoded images so list taps and detail rendering need no HTTP.
    final image = (await tester.runAsync(() => createTestImage()))!;
    for (final item in _items) {
      PaintingBinding.instance.imageCache.putIfAbsent(
        CachedNetworkImageProvider(item.artworkUrl),
        () => OneFrameImageStreamCompleter(
          SynchronousFuture(ImageInfo(image: image.clone())),
        ),
      );
    }
    image.dispose();
    addTearDown(() => PaintingBinding.instance.imageCache.clear());
    await tester.binding.setSurfaceSize(size);
    await tester.pumpWidget(
      RepositoryProvider<PokemonRepository>.value(
        value: testRepository,
        child: BlocProvider.value(
          value: listCubit,
          child: MaterialApp(theme: pokeTheme, home: const PokedexPage()),
        ),
      ),
    );
  }

  List<Page<dynamic>> pages(WidgetTester tester) => tester
      .widget<Navigator>(
        find.descendant(
          of: find.byType(PokedexPage),
          matching: find.byType(Navigator),
        ),
      )
      .pages;

  PokemonDetailsCubit detailsCubit(WidgetTester tester) => tester
      .element(find.byType(PokemonDetailsView))
      .read<PokemonDetailsCubit>();

  double scrollOffset(WidgetTester tester) => tester
      .state<ScrollableState>(
        find.descendant(
          of: find.byType(PokemonListPage),
          matching: find.byType(Scrollable),
        ),
      )
      .position
      .pixels;

  Future<void> select(WidgetTester tester, String name) => tester.tap(
    find.descendant(
      of: find.byType(PokemonListPage),
      matching: find.text('${name[0].toUpperCase()}${name.substring(1)}'),
    ),
  );
}

class _PokemonTestRepository implements PokemonRepository {
  int requests = 0;
  late Future<PokemonPageDto> Function(String) onGetPage;

  @override
  Future<PokemonPageDto> getPage(String url) => onGetPage(url);

  @override
  Future<PokemonDetailsDto> getPokemonDetails(String name) {
    requests++;
    final item = _items.firstWhere((item) => item.name.toLowerCase() == name);
    return Future.value(
      PokemonDetailsDto(
        id: int.parse(item.id),
        name: name,
        height: 7,
        weight: 69,
        baseExperience: 64,
        sprites: PokemonSpritesDto(frontDefault: item.artworkUrl),
        types: const [],
        stats: const [
          PokemonStatDto(
            baseStat: 45,
            effort: 0,
            stat: NamedResourceDto(
              name: 'hp',
              url: 'https://pokeapi.co/api/v2/stat/1/',
            ),
          ),
        ],
      ),
    );
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

final _items = [
  _item('pikachu', 25),
  _item('bulbasaur', 1),
  for (var i = 0; i < 38; i++) _item('pokemon$i', 100 + i),
];

PokemonItemModel _item(String name, int id) => PokemonItemModel(
  PokemonItemDto(name: name, url: 'https://pokeapi.co/api/v2/pokemon/$id/'),
);
