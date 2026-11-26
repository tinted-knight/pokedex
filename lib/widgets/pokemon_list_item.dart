import 'package:flutter/widgets.dart';
import 'package:pokedex/models_shared/pokemon_item_model.dart';
import 'package:pokedex/theme/pokemon_theme.dart';
import 'package:pokedex/widgets/pokemon_image.dart';

class const PokemonListItem({
  super.key,
  required final PokemonItemModel pokemon,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          PokemonImage(
            imageUrl: pokemon.artworkUrl,
            width: 50,
            height: 50,
          ),
          const SizedBox(width: 16.0),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  pokemon.name,
                  style: context.pokemonTheme.textTheme.listTitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text("#${pokemon.id}"),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
