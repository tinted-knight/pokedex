import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:pokedex/api/pokemon_api.dart';
import 'package:pokedex/features/pokedex/pokedex_page.dart';
import 'package:pokedex/features/home/pokemon_list_cubit.dart';
import 'package:pokedex/features/home/pokemon_list_state.dart';
import 'package:pokedex/data/pokemon_repository.dart';
import 'package:pokedex/theme/pokemon_theme.dart';
import 'package:provider/provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await Hive.openBox('pokemon');

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Provider(
      create: (context) => PokemonRepository(
        PokemonApi(Dio()),
        Hive.box('pokemon'),
      ),
      child: BlocProvider(
        create: (context) => PokemonListCubit(
          const PokemonListState(isLoading: true),
          repository: context.read<PokemonRepository>(),
        )..load().ignore(),
        child: MaterialApp(
          title: 'Pokedex Sample App',
          theme: pokeTheme,
          home: PokedexPage(),
        ),
      ),
    );
  }
}
