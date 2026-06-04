import 'package:flutter/material.dart';

import 'app_colors.dart';

/// Resolves brand image assets (the bicho, the bordered avatar, the seal) for a
/// given brand tint. Every member shares the same drawing; only the ink color
/// changes, so each tint maps to a pre-rendered color variant on disk.
abstract final class BrandAssets {
  /// Maps a brand color to the asset color slug used in filenames.
  static String slugForColor(Color color) {
    return switch (color.toARGB32()) {
      0xFFE23A18 => 'vermelhao',
      0xFFF4B000 => 'pequi',
      0xFFE11A6E => 'maracuja',
      0xFF12894A => 'mato',
      0xFF1C72B8 => 'piscina',
      0xFF221C15 => 'tinta',
      0xFFF2E6CB => 'papel',
      _ => 'vermelhao',
    };
  }

  /// Standalone bicho silhouette (no border) in the given tint.
  static String bicho(Color color) => 'assets/animal/png/bicho-${slugForColor(color)}.png';

  /// Bordered squircle avatar (bicho stamped inside a frame) in the given tint.
  static String avatar(Color color) => 'assets/animal/avatar/avatar-${slugForColor(color)}.png';

  // --- Seal / logo ---
  static const String sealVermelhao = 'assets/logo/png/selo-vermelhao.png';
  static const String sealTinta = 'assets/logo/png/selo-tinta.png';

  /// Picks the seal variant closest to [color] (vermelhão vs tinta).
  static String seal(Color color) =>
      color == AppColors.tinta ? sealTinta : sealVermelhao;

  // --- Paw ---
  static const String pawPapel = 'assets/icones-ui/png/patinha-papel.png';
  static const String pawTinta = 'assets/icones-ui/png/patinha-tinta.png';
}
