import 'package:flutter/material.dart';

@immutable
class PokemonTheme extends ThemeExtension<PokemonTheme> {
  const PokemonTheme({
    required this.appBarBackground,
    required this.accent,
    required this.border,
    required this.cardBackground,
    required this.statBar,
    required this.textTheme,
  });

  final Color appBarBackground;
  final Color accent;
  final Color border;
  final Color cardBackground;
  final Color statBar;
  final PokemonTextTheme textTheme;

  Color statColor(int value) => value < 50
      ? const Color(0xFFF97316)
      : value < 80
      ? const Color(0xFFEAB308)
      : value < 100
      ? const Color(0xFF84CC16)
      : statBar;

  @override
  PokemonTheme copyWith({
    Color? appBarBackground,
    Color? accent,
    Color? border,
    Color? cardBackground,
    Color? statBar,
    PokemonTextTheme? textTheme,
  }) {
    return PokemonTheme(
      appBarBackground: appBarBackground ?? this.appBarBackground,
      accent: accent ?? this.accent,
      border: border ?? this.border,
      cardBackground: cardBackground ?? this.cardBackground,
      statBar: statBar ?? this.statBar,
      textTheme: textTheme ?? this.textTheme,
    );
  }

  @override
  PokemonTheme lerp(covariant PokemonTheme? other, double t) {
    if (other == null) return this;

    return PokemonTheme(
      appBarBackground: Color.lerp(
        appBarBackground,
        other.appBarBackground,
        t,
      )!,
      accent: Color.lerp(accent, other.accent, t)!,
      border: Color.lerp(border, other.border, t)!,
      cardBackground: Color.lerp(cardBackground, other.cardBackground, t)!,
      statBar: Color.lerp(statBar, other.statBar, t)!,
      textTheme: textTheme.lerp(other.textTheme, t),
    );
  }
}

@immutable
class PokemonTextTheme {
  const PokemonTextTheme({
    required this.listTitle,
    required this.pokemonName,
    required this.sectionTitle,
    required this.description,
    required this.typeLabel,
    required this.statName,
    required this.statValue,
    required this.metricLabel,
    required this.metricValue,
  });

  final TextStyle listTitle;
  final TextStyle pokemonName;
  final TextStyle sectionTitle;
  final TextStyle description;
  final TextStyle typeLabel;
  final TextStyle statName;
  final TextStyle statValue;
  final TextStyle metricLabel;
  final TextStyle metricValue;

  PokemonTextTheme lerp(PokemonTextTheme other, double t) {
    return PokemonTextTheme(
      listTitle: TextStyle.lerp(listTitle, other.listTitle, t)!,
      pokemonName: TextStyle.lerp(pokemonName, other.pokemonName, t)!,
      sectionTitle: TextStyle.lerp(sectionTitle, other.sectionTitle, t)!,
      description: TextStyle.lerp(description, other.description, t)!,
      typeLabel: TextStyle.lerp(typeLabel, other.typeLabel, t)!,
      statName: TextStyle.lerp(statName, other.statName, t)!,
      statValue: TextStyle.lerp(statValue, other.statValue, t)!,
      metricLabel: TextStyle.lerp(metricLabel, other.metricLabel, t)!,
      metricValue: TextStyle.lerp(metricValue, other.metricValue, t)!,
    );
  }
}

extension PokemonThemeContext on BuildContext {
  PokemonTheme get pokemonTheme => Theme.of(this).extension<PokemonTheme>()!;
}

final pokeTheme = ThemeData(
  colorScheme: .light(
    primary: Colors.white,
  ),
  textTheme: TextTheme(
    bodyMedium: TextStyle(
      fontSize: 16,
    ),
  ),
  extensions: const [
    PokemonTheme(
      appBarBackground: Colors.white,
      accent: Color(0xff9CA3AF),
      border: Color(0xffF3F4F6),
      cardBackground: Color(0xffF8F9FA),
      statBar: Color(0xff16A34A),
      textTheme: PokemonTextTheme(
        listTitle: TextStyle(fontSize: 16, fontWeight: .w500),
        pokemonName: TextStyle(fontSize: 28, fontWeight: .bold),
        sectionTitle: TextStyle(fontSize: 18, fontWeight: .bold),
        description: TextStyle(fontSize: 16),
        typeLabel: TextStyle(fontSize: 14, fontWeight: .w600),
        statName: TextStyle(fontSize: 16, fontWeight: .w600),
        statValue: TextStyle(fontSize: 16, fontWeight: .bold),
        metricLabel: TextStyle(
          fontSize: 12,
          fontWeight: .w600,
          letterSpacing: 0.8,
          color: Color(0xff4B5563),
        ),
        metricValue: TextStyle(fontSize: 28, fontWeight: .bold),
      ),
    ),
  ],
);
