import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pokedex/models_shared/pokemon_item_model.dart';
import 'package:pokedex/features/home/pokemon_list_cubit.dart';
import 'package:pokedex/features/home/pokemon_list_state.dart';
import 'package:pokedex/theme/pokemon_theme.dart';
import 'package:pokedex/widgets/pokemon_list_item.dart';

class PokemonListPage extends StatefulWidget {
  const PokemonListPage({
    super.key,
    required this.onPokemonSelected,
    this.initialScrollOffset = 0,
    this.onScrollOffsetChanged,
  });

  final ValueChanged<PokemonItemModel> onPokemonSelected;
  final double initialScrollOffset;
  final ValueChanged<double>? onScrollOffsetChanged;

  @override
  State<PokemonListPage> createState() => _PokemonListPageState();
}

class _PokemonListPageState extends State<PokemonListPage> {
  static const _paginationThreshold = 300.0;

  late final ScrollController scrollController;

  @override
  void initState() {
    super.initState();

    scrollController = ScrollController(
      initialScrollOffset: widget.initialScrollOffset,
    );
    scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    scrollController.dispose();

    super.dispose();
  }

  void _onScroll() {
    if (!scrollController.hasClients) return;

    widget.onScrollOffsetChanged?.call(scrollController.offset);

    final position = scrollController.position;
    if (position.userScrollDirection != ScrollDirection.reverse) return;

    if (scrollController.position.extentAfter <= _paginationThreshold) {
      unawaited(context.read<PokemonListCubit>().loadNextPage());
    }
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<PokemonListCubit>();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: context.pokemonTheme.appBarBackground,
        title: Text("Pokedex Sample App"),
        automaticallyImplyLeading: false,
      ),
      body: SafeArea(
        child: NotificationListener<ScrollMetricsNotification>(
          // If the list fits after layout or resize, there's no scroll event to trigger pagination.
          onNotification: (notification) {
            if (notification.metrics.maxScrollExtent == 0) {
              unawaited(cubit.loadNextPage());
            }

            return false;
          },
          child: BlocBuilder<PokemonListCubit, PokemonListState>(
            builder: (context, pokeList) {
              if (pokeList.items.isEmpty && pokeList.isLoading) {
                return Center(
                  child: CircularProgressIndicator(
                    color: context.pokemonTheme.accent,
                  ),
                );
              }

              if (pokeList.items.isEmpty) {
                return const Center(child: Text('No Pokémon found.'));
              }

              return ListView.separated(
                controller: scrollController,
                itemCount: pokeList.itemCount,
                separatorBuilder: (context, i) => Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Container(
                    height: 0.5,
                    color: context.pokemonTheme.border,
                  ),
                ),
                itemBuilder: (context, i) {
                  if (i == pokeList.items.length) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      child: Center(
                        child: CircularProgressIndicator(
                          color: context.pokemonTheme.accent,
                        ),
                      ),
                    );
                  }

                  final pokemon = pokeList.items[i];

                  return InkWell(
                    onTap: () => widget.onPokemonSelected(pokemon),
                    child: PokemonListItem(
                      key: ValueKey(pokemon.id),
                      pokemon: pokemon,
                    ),
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }
}
