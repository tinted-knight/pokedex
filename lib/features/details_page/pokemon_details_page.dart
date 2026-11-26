import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pokedex/data/pokemon_repository.dart';
import 'package:pokedex/features/details_page/pokemon_details_cubit.dart';
import 'package:pokedex/features/details_page/pokemon_details_state.dart';
import 'package:pokedex/theme/pokemon_theme.dart';
import 'package:pokedex/widgets/pokemon_image.dart';
import 'package:pokedex/widgets/pokemon_stats.dart';
import 'package:pokedex/widgets/pokemon_summary.dart';
import 'package:pokedex/widgets/pokemon_type_pill.dart';

class PokemonDetailsPage extends StatelessWidget {
  const PokemonDetailsPage({
    super.key,
    required this.name,
    required this.previewImageUrl,
  });

  final String name;
  final String previewImageUrl;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => PokemonDetailsCubit(
        const PokemonDetailsStateLoading(),
        repository: context.read<PokemonRepository>(),
        name: name,
      )..load().ignore(),
      child: PokemonDetailsView(
        previewImageUrl: previewImageUrl,
      ),
    );
  }
}

class PokemonDetailsView extends StatelessWidget {
  const PokemonDetailsView({
    super.key,
    required this.previewImageUrl,
  });

  final String previewImageUrl;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: BlocBuilder<PokemonDetailsCubit, PokemonDetailsState>(
        builder: (context, state) => switch (state) {
          PokemonDetailsStateLoading() => ListView(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            children: [
              PokemonImage(
                imageUrl: previewImageUrl,
                height: 200,
              ),
              LinearProgressIndicator(
                minHeight: 1,
                color: context.pokemonTheme.accent,
                backgroundColor: Colors.transparent,
              ),
            ],
          ),
          PokemonDetailsStateError(:final error) => Center(child: Text(error)),
          PokemonDetailsStateLoaded() => _PokemonDetailsContent(state: state),
        },
      ),
    );
  }
}

class _PokemonDetailsContent extends StatelessWidget {
  const _PokemonDetailsContent({required this.state});

  final PokemonDetailsStateLoaded state;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      children: [
        _ArtworkCarousel(urls: state.artworkUrls),
        Text(
          state.name,
          style: context.pokemonTheme.textTheme.pokemonName,
        ),
        const SizedBox(height: 12.0),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            spacing: 4.0,
            children: state.types.map((type) => PokemonTypePill(type: type)).toList(),
          ),
        ),
        const SizedBox(height: 12.0),
        PokemonSummary(
          baseExperience: state.baseExperience,
          totalStats: state.totalStats,
        ),
        const SizedBox(height: 12.0),
        PokemonStats(stats: state.stats),
      ],
    );
  }
}

class _ArtworkCarousel extends StatefulWidget {
  const _ArtworkCarousel({required this.urls});

  final List<String> urls;

  @override
  State<_ArtworkCarousel> createState() => _ArtworkCarouselState();
}

class _ArtworkCarouselState extends State<_ArtworkCarousel> {
  final _pageController = PageController();
  int _currentPage = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final accent = context.pokemonTheme.accent;
    if (widget.urls.isEmpty) return const SizedBox.shrink();

    return Column(
      children: [
        SizedBox(
          height: 200,
          child: Stack(
            children: [
              PageView.builder(
                controller: _pageController,
                itemCount: widget.urls.length,
                onPageChanged: (page) => setState(() => _currentPage = page),
                itemBuilder: (context, index) => PokemonImage(
                  imageUrl: widget.urls[index],
                ),
              ),
              if (widget.urls.length > 1) ...[
                _currentPage == 0
                    ? const SizedBox.shrink()
                    : Align(
                        alignment: Alignment.centerLeft,
                        child: IconButton(
                          tooltip: 'Previous image',
                          icon: const Icon(Icons.chevron_left),
                          color: accent,
                          onPressed: () => _pageController.previousPage(
                            duration: const Duration(milliseconds: 250),
                            curve: Curves.easeInOut,
                          ),
                        ),
                      ),
                _currentPage == widget.urls.length - 1
                    ? const SizedBox.shrink()
                    : Align(
                        alignment: Alignment.centerRight,
                        child: IconButton(
                          tooltip: 'Next image',
                          icon: const Icon(Icons.chevron_right),
                          color: accent,
                          onPressed: () => _pageController.nextPage(
                            duration: const Duration(milliseconds: 250),
                            curve: Curves.easeInOut,
                          ),
                        ),
                      ),
              ],
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 8,
            children: [
              for (var index = 0; index < widget.urls.length; index++)
                Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: accent.withValues(
                      alpha: index == _currentPage ? 1 : 0.3,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
