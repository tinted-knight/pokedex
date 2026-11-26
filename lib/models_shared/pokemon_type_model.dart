import 'package:flutter/painting.dart';
import 'package:pokedex/api/models/pokemon_details_dto.dart';

class PokemonTypeModel {
  const PokemonTypeModel(this._dto);

  final PokemonTypeDto _dto;

  String get name {
    final name = _dto.type.name;
    return name.isEmpty ? name : '${name[0].toUpperCase()}${name.substring(1)}';
  }

  ({Color background, Color foreground}) colors() =>
      switch (_dto.type.name.toLowerCase()) {
        'normal' => (
          background: const Color(0xFFF5F0E6),
          foreground: const Color(0xFF57534E),
        ),
        'fire' => (
          background: const Color(0xFFFFEDD5),
          foreground: const Color(0xFF9A3412),
        ),
        'water' => (
          background: const Color(0xFFDBEAFE),
          foreground: const Color(0xFF1E40AF),
        ),
        'grass' => (
          background: const Color(0xFFDCFCE7),
          foreground: const Color(0xFF166534),
        ),
        'electric' => (
          background: const Color(0xFFFEF9C3),
          foreground: const Color(0xFF854D0E),
        ),
        'ice' => (
          background: const Color(0xFFCFFAFE),
          foreground: const Color(0xFF155E75),
        ),
        'fighting' => (
          background: const Color(0xFFFEE2E2),
          foreground: const Color(0xFF991B1B),
        ),
        'poison' => (
          background: const Color(0xFFF3E8FF),
          foreground: const Color(0xFF6B21A8),
        ),
        'ground' => (
          background: const Color(0xFFFEF3C7),
          foreground: const Color(0xFF92400E),
        ),
        'flying' => (
          background: const Color(0xFFE0F2FE),
          foreground: const Color(0xFF075985),
        ),
        'psychic' => (
          background: const Color(0xFFFAE8FF),
          foreground: const Color(0xFF86198F),
        ),
        'bug' => (
          background: const Color(0xFFECFCCB),
          foreground: const Color(0xFF3F6212),
        ),
        'rock' => (
          background: const Color(0xFFF5EFE0),
          foreground: const Color(0xFF6B4F1D),
        ),
        'ghost' => (
          background: const Color(0xFFEDE9FE),
          foreground: const Color(0xFF5B21B6),
        ),
        'dragon' => (
          background: const Color(0xFFE0E7FF),
          foreground: const Color(0xFF3730A3),
        ),
        'dark' => (
          background: const Color(0xFFE7E5E4),
          foreground: const Color(0xFF292524),
        ),
        'steel' => (
          background: const Color(0xFFE2E8F0),
          foreground: const Color(0xFF334155),
        ),
        'fairy' => (
          background: const Color(0xFFFFE4E6),
          foreground: const Color(0xFF9F1239),
        ),
        _ => (
          background: const Color(0xFFF3F4F6),
          foreground: const Color(0xFF374151),
        ),
      };
}
