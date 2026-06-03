import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// The "bicho indefinido" — the single generic creature silhouette that every
/// member shares. Only the [tint] changes per member; the eyes and snout are
/// punched out in [cutout] (paper, by default).
///
/// This is the recolorable mascot the brand guide describes: not a cat, not a
/// fox, not a bear — just "an animal".
class MascotIcon extends StatelessWidget {
  const MascotIcon({
    super.key,
    required this.tint,
    this.cutout = AppColors.paper,
    this.size = 48,
  });

  /// The silhouette fill color (the member's avatar tint).
  final Color tint;

  /// The color punched out for eyes and snout. Defaults to paper.
  final Color cutout;

  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _MascotPainter(tint: tint, cutout: cutout),
      ),
    );
  }
}

class _MascotPainter extends CustomPainter {
  _MascotPainter({required this.tint, required this.cutout});

  final Color tint;
  final Color cutout;

  @override
  void paint(Canvas canvas, Size size) {
    final double s = size.shortestSide;
    final double k = s / 100.0; // work in a 100x100 design space
    double x(double v) => v * k;
    double y(double v) => v * k;

    final Paint fill = Paint()
      ..color = tint
      ..isAntiAlias = true
      ..style = PaintingStyle.fill;
    final Paint hole = Paint()
      ..color = cutout
      ..isAntiAlias = true
      ..style = PaintingStyle.fill;

    // Ears — two pointed triangles, slightly rounded at the base.
    final Path leftEar = Path()
      ..moveTo(x(20), y(10))
      ..lineTo(x(45), y(34))
      ..lineTo(x(30), y(44))
      ..close();
    final Path rightEar = Path()
      ..moveTo(x(80), y(10))
      ..lineTo(x(55), y(34))
      ..lineTo(x(70), y(44))
      ..close();
    canvas.drawPath(leftEar, fill);
    canvas.drawPath(rightEar, fill);

    // Head — a rounded blob, a touch wider than tall.
    final Rect headRect = Rect.fromCenter(
      center: Offset(x(50), y(60)),
      width: x(62),
      height: y(60),
    );
    canvas.drawRRect(
      RRect.fromRectXY(headRect, x(30), y(28)),
      fill,
    );

    // Eyes — two tall rounded ovals.
    final Rect leftEye = Rect.fromCenter(
      center: Offset(x(40), y(56)),
      width: x(11),
      height: y(16),
    );
    final Rect rightEye = Rect.fromCenter(
      center: Offset(x(60), y(56)),
      width: x(11),
      height: y(16),
    );
    canvas.drawRRect(RRect.fromRectXY(leftEye, x(5.5), y(8)), hole);
    canvas.drawRRect(RRect.fromRectXY(rightEye, x(5.5), y(8)), hole);

    // Snout — a single circle below and between the eyes.
    canvas.drawCircle(Offset(x(50), y(72)), x(6.5), hole);
  }

  @override
  bool shouldRepaint(_MascotPainter old) =>
      old.tint != tint || old.cutout != cutout;
}
