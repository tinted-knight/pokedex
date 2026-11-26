import 'package:flutter/material.dart';
import 'package:pokedex/theme/pokemon_theme.dart';
import 'package:pokedex/widgets/rounded_panel.dart';

class PokemonSummary extends StatelessWidget {
  const PokemonSummary({
    super.key,
    required this.baseExperience,
    required this.totalStats,
  });

  final int? baseExperience;
  final int totalStats;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 12,
      children: [
        Expanded(
          child: _SummaryMetric(
            label: 'BASE EXP',
            value: baseExperience?.toString() ?? '—',
          ),
        ),
        Expanded(
          child: _SummaryMetric(label: 'TOTAL STATS', value: '$totalStats'),
        ),
      ],
    );
  }
}

class _SummaryMetric extends StatelessWidget {
  const _SummaryMetric({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final textTheme = context.pokemonTheme.textTheme;

    return RoundedPanel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: textTheme.metricLabel),
          const SizedBox(height: 8),
          Text(value, style: textTheme.metricValue),
        ],
      ),
    );
  }
}
