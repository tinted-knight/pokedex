import 'package:flutter/material.dart';
import 'package:pokedex/theme/pokemon_theme.dart';

class RoundedPanel extends StatelessWidget {
  const RoundedPanel({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
  });

  final Widget child;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: context.pokemonTheme.cardBackground,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(padding: padding, child: child),
    );
  }
}
