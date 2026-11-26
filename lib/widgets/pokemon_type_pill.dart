import 'package:flutter/widgets.dart';
import 'package:pokedex/models_shared/pokemon_type_model.dart';
import 'package:pokedex/theme/pokemon_theme.dart';

class const PokemonTypePill({
  super.key,
  required final PokemonTypeModel type,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final colors = type.colors();

    return DecoratedBox(
      decoration: ShapeDecoration(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(100.0),
        ),
        color: colors.background,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          vertical: 6.0,
          horizontal: 12.0,
        ),
        child: Text(
          type.name,
          style: context.pokemonTheme.textTheme.typeLabel.copyWith(
            color: colors.foreground,
          ),
        ),
      ),
    );
  }
}
