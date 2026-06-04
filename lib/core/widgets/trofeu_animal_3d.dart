import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:model_viewer_plus/model_viewer_plus.dart';

/// The welcome-screen trophy: a 3D bicho model that spins on its own the
/// moment the screen opens, floating over the cream backdrop with no box or
/// border. Users can also drag to rotate it by hand.
///
/// Each time the screen opens (i.e. each member who accepts an invite) the
/// trophy is recolored with a fresh random hue — applied only to the 3D model,
/// via the model-viewer JS API once the .glb finishes loading. Pass [color] to
/// pin a specific tint instead of randomizing.
class TrofeuAnimal3D extends StatefulWidget {
  const TrofeuAnimal3D({super.key, this.size = 300, this.color});

  final double size;

  /// Overrides the random tint. When null, a vivid random color is chosen
  /// once when the widget mounts.
  final Color? color;

  @override
  State<TrofeuAnimal3D> createState() => _TrofeuAnimal3DState();
}

class _TrofeuAnimal3DState extends State<TrofeuAnimal3D> {
  late final Color _tint = widget.color ?? _randomVividColor();

  /// A lively, saturated hue — anywhere on the wheel, but never muddy, washed
  /// out, or so light it disappears against the cream paper.
  static Color _randomVividColor() {
    final double hue = math.Random().nextDouble() * 360.0;
    return HSVColor.fromAHSV(1.0, hue, 0.68, 0.92).toColor();
  }

  /// glTF base-color factors are linear; our [Color] is sRGB. Convert so the
  /// rendered trophy matches the intended hue instead of coming out dark.
  static double _toLinear(double c) =>
      c <= 0.04045 ? c / 12.92 : math.pow((c + 0.055) / 1.055, 2.4).toDouble();

  String _recolorJs() {
    final int argb = _tint.toARGB32();
    final double r = _toLinear(((argb >> 16) & 0xFF) / 255.0);
    final double g = _toLinear(((argb >> 8) & 0xFF) / 255.0);
    final double b = _toLinear((argb & 0xFF) / 255.0);
    final String rgba =
        '[${r.toStringAsFixed(4)}, ${g.toStringAsFixed(4)}, ${b.toStringAsFixed(4)}, 1.0]';
    // Tint every material's base color once the model has loaded.
    return '''
(function () {
  var mv = document.getElementById('trofeu') || document.querySelector('model-viewer');
  if (!mv) return;
  function tint() {
    try {
      var mats = mv.model && mv.model.materials;
      if (!mats) return;
      for (var i = 0; i < mats.length; i++) {
        mats[i].pbrMetallicRoughness.setBaseColorFactor($rgba);
      }
    } catch (e) {}
  }
  mv.addEventListener('load', tint);
  if (mv.loaded) tint();
})();
''';
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.size,
      height: widget.size,
      child: ModelViewer(
        id: 'trofeu',
        src: 'assets/3d/trofeu_animal.glb',
        // Spin immediately on open, like a slowly turning trophy.
        autoRotate: true,
        autoRotateDelay: 0,
        rotationPerSecond: '28deg',
        // Let the user drag to rotate manually as well.
        cameraControls: true,
        disableZoom: true,
        interactionPrompt: InteractionPrompt.none,
        // Inherit the cream of the screen behind it — float, don't box.
        backgroundColor: Colors.transparent,
        cameraOrbit: '0deg 75deg 105%',
        // Recolor the model itself with this member's random tint.
        relatedJs: _recolorJs(),
      ),
    );
  }
}
