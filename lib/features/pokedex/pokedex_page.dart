import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pokedex/features/details_page/pokemon_details_page.dart';
import 'package:pokedex/features/pokedex/pokedex_cubit.dart';
import 'package:pokedex/features/pokedex/pokedex_state.dart';
import 'package:pokedex/features/home/pokemon_list_page.dart';
import 'package:pokedex/theme/pokemon_theme.dart';

/// Owns selection state for both the compact and wide layouts.
class PokedexPage extends StatelessWidget {
  const PokedexPage({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (context) => PokedexCubit(),
    child: const PokedexView(),
  );
}

class PokedexView extends StatefulWidget {
  const PokedexView({super.key});

  @override
  State<PokedexView> createState() => _PokedexViewState();
}

class _PokedexViewState extends State<PokedexView> {
  // Keep the details route when resizing or selecting another Pokémon.
  static const _detailsPageKey = ValueKey('details');
  final _navigatorKey = GlobalKey<NavigatorState>();
  // The list can be recreated when moving between a route and the sidebar.
  double _listScrollOffset = 0;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PokedexCubit, PokedexState>(
      builder: (context, state) => LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth >= 900;
          final selected = state.selectedPokemon;
          final list = PokemonListPage(
            initialScrollOffset: _listScrollOffset,
            onScrollOffsetChanged: (offset) => _listScrollOffset = offset,
            onPokemonSelected: context.read<PokedexCubit>().selectPokemon,
          );

          // Width changes the page stack and sidebar, not the selected Pokémon.
          return Row(
            children: [
              if (isWide) ...[
                SizedBox(width: 320, child: list),
                VerticalDivider(width: 1, color: context.pokemonTheme.border),
              ],
              Expanded(
                child: HeroControllerScope.none(
                  child: NavigatorPopHandler(
                    // Forward system back to this nested Navigator first.
                    onPopWithResult: (_) => _navigatorKey.currentState!.pop(),
                    child: Navigator(
                      key: _navigatorKey,
                      pages: [
                        // Compact screens keep the list below the details route.
                        if (!isWide)
                          MaterialPage(
                            key: const ValueKey('list'),
                            child: list,
                          ),
                        if (isWide || selected != null)
                          MaterialPage(
                            key: _detailsPageKey,
                            child: selected == null
                                ? const Scaffold(
                                    body: Center(
                                      child: Text('Select a Pokémon'),
                                    ),
                                  )
                                : PokemonDetailsPage(
                                    // Preserve the details Cubit on resize; recreate
                                    // it only when a different Pokémon is selected.
                                    key: ValueKey(selected.id),
                                    name: selected.name.toLowerCase(),
                                    previewImageUrl: selected.artworkUrl,
                                  ),
                          ),
                      ],
                      onDidRemovePage: (page) {
                        // Removing the list on resize must not clear selection.
                        if (page.key == _detailsPageKey) {
                          context.read<PokedexCubit>().clearSelection();
                        }
                      },
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
