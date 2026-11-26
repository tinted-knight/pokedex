import 'package:flutter/material.dart';
import 'package:pokedex/theme/pokemon_theme.dart';

const _kMaxBaseStat = 255;

class PokemonStats extends StatelessWidget {
  const PokemonStats({super.key, required this.stats});

  final List<({String name, int value})> stats;

  @override
  Widget build(BuildContext context) {
    final theme = context.pokemonTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Stats', style: theme.textTheme.sectionTitle),
            Text('scale 0–$_kMaxBaseStat', style: theme.textTheme.description),
          ],
        ),
        const SizedBox(height: 12),
        for (final stat in stats)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Row(
              children: [
                SizedBox(
                  width: 64,
                  child: Text(stat.name, style: theme.textTheme.statName),
                ),
                SizedBox(
                  width: 32,
                  child: Text(
                    '${stat.value}',
                    textAlign: TextAlign.right,
                    style: theme.textTheme.statValue,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(999),
                    child: LinearProgressIndicator(
                      value: (stat.value / _kMaxBaseStat).clamp(0.0, 1.0),
                      minHeight: 10,
                      borderRadius: BorderRadius.circular(999),
                      valueColor: AlwaysStoppedAnimation(
                        theme.statColor(stat.value),
                      ),
                      backgroundColor: theme.border,
                      stopIndicatorRadius: 0,
                      semanticsLabel: stat.name,
                      semanticsValue: '${stat.value}',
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
