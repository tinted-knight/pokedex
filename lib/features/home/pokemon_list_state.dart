import 'package:pokedex/models_shared/pokemon_item_model.dart';

class PokemonListState {
  static const _unset = Object();

  const PokemonListState({
    this.items = const [],
    this.nextUrl,
    this.isLoading = false,
    this.error,
  });

  final List<PokemonItemModel> items;
  final String? nextUrl;
  final bool isLoading;
  final String? error;

  bool get hasMore => nextUrl != null;

  int get itemCount {
    final showPaginationRow = hasMore && error == null;
    return showPaginationRow ? items.length + 1 : items.length;
  }

  PokemonListState copyWith({
    List<PokemonItemModel>? items,
    Object? nextUrl = _unset,
    bool? isLoading,
    Object? error = _unset,
  }) {
    return PokemonListState(
      items: items ?? this.items,
      nextUrl: identical(nextUrl, _unset) ? this.nextUrl : nextUrl as String?,
      isLoading: isLoading ?? this.isLoading,
      error: identical(error, _unset) ? this.error : error as String?,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! PokemonListState ||
        other.runtimeType != runtimeType ||
        other.nextUrl != nextUrl ||
        other.isLoading != isLoading ||
        other.error != error ||
        other.items.length != items.length) {
      return false;
    }

    for (var i = 0; i < items.length; i++) {
      if (items[i] != other.items[i]) {
        return false;
      }
    }
    return true;
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    nextUrl,
    isLoading,
    error,
    Object.hashAll(items),
  );
}
