import 'package:flutter/material.dart';

/// Brand palette from the "Clube dos Animais" brand guide.
///
/// Tropicalist and warm: saturated inks printed over warm beige paper.
/// Never use pure white — [paper] is the canvas.
abstract final class AppColors {
  /// Primary. Seal, brand, actions.
  static const Color vermelhao = Color(0xFFE23A18);

  /// Tropical sun. Highlights, overprint.
  static const Color amareloPequi = Color(0xFFF4B000);

  /// Warm accent. States, avatars.
  static const Color rosaMaracuja = Color(0xFFE11A6E);

  /// Accent. "free"/ok states.
  static const Color verdeMato = Color(0xFF12894A);

  /// Rare cold. Pinpoint balance.
  static const Color azulPiscina = Color(0xFF1C72B8);

  /// Text and stroke. Warm near-black.
  static const Color tinta = Color(0xFF221C15);

  /// Background. Warm beige, never white.
  static const Color paper = Color(0xFFF2E6CB);

  /// Muted ink for secondary text over paper.
  static const Color inkMuted = Color(0xFF8A7E68);

  /// Hairline over paper.
  static const Color hairline = Color(0x22221C15);

  /// The pool of avatar tints applied to the mascot, one per member.
  static const List<Color> avatarPalette = <Color>[
    vermelhao,
    amareloPequi,
    rosaMaracuja,
    verdeMato,
    azulPiscina,
  ];
}
