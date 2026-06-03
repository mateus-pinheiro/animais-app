import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import 'mascot_icon.dart';

/// The "falso brasão" — the rubber-stamp seal the whole brand turns around.
/// Double ring, circular text, two stars, the mascot in the center and the
/// "OS ANIMAIS" band. Rendered as a recolorable vector; tilt it with the
/// [tilt] degrees (the guide allows −3°..+3°).
class BrandEmblem extends StatelessWidget {
  const BrandEmblem({
    super.key,
    this.size = 96,
    this.color = AppColors.vermelhao,
    this.tilt = -2,
  });

  final double size;
  final Color color;

  /// Tilt in degrees — a real stamp never lands straight.
  final double tilt;

  @override
  Widget build(BuildContext context) {
    return Transform.rotate(
      angle: tilt * math.pi / 180,
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          painter: _EmblemPainter(color: color),
          child: Center(
            child: Padding(
              padding: EdgeInsets.only(bottom: size * 0.16),
              child: MascotIcon(tint: color, cutout: AppColors.paper, size: size * 0.30),
            ),
          ),
        ),
      ),
    );
  }
}

class _EmblemPainter extends CustomPainter {
  _EmblemPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final Offset center = Offset(size.width / 2, size.height / 2);
    final double r = size.shortestSide / 2;
    final Paint stroke = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = r * 0.035
      ..isAntiAlias = true;

    // Double ring.
    canvas.drawCircle(center, r * 0.96, stroke);
    canvas.drawCircle(center, r * 0.80, stroke);

    // Curved text.
    _drawArcText(canvas, center, 'CLUBE DOS ANIMAIS', r * 0.88,
        startAngle: -math.pi * 0.78, sweep: math.pi * 0.92, size: r * 0.13);
    _drawArcText(canvas, center, 'SÓ POR CONVITE', r * 0.88,
        startAngle: math.pi * 0.74, sweep: -math.pi * 0.66, size: r * 0.12,
        flip: true);

    // Two little stars at the sides.
    _drawStar(canvas, center.translate(-r * 0.80, 0), r * 0.07);
    _drawStar(canvas, center.translate(r * 0.80, 0), r * 0.07);

    // "OS ANIMAIS" band below the mascot.
    _drawCenteredText(canvas, center.translate(0, r * 0.30), 'OS ANIMAIS',
        r * 0.20, FontWeight.w900);
    _drawCenteredText(canvas, center.translate(0, r * 0.52), 'EST. 2026',
        r * 0.085, FontWeight.w700);
  }

  void _drawCenteredText(
      Canvas canvas, Offset center, String text, double fontSize, FontWeight w) {
    final TextPainter tp = TextPainter(
      text: TextSpan(
        text: text,
        style: TextStyle(
          color: color,
          fontSize: fontSize,
          fontWeight: w,
          letterSpacing: fontSize * 0.04,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    tp.paint(canvas, center - Offset(tp.width / 2, tp.height / 2));
  }

  void _drawArcText(
    Canvas canvas,
    Offset center,
    String text,
    double radius, {
    required double startAngle,
    required double sweep,
    required double size,
    bool flip = false,
  }) {
    final double step = sweep / (text.length);
    for (int i = 0; i < text.length; i++) {
      final double angle = startAngle + step * (i + 0.5);
      final TextPainter tp = TextPainter(
        text: TextSpan(
          text: text[i],
          style: TextStyle(
            color: color,
            fontSize: size,
            fontWeight: FontWeight.w800,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      canvas.save();
      final Offset pos = Offset(
        center.dx + radius * math.cos(angle),
        center.dy + radius * math.sin(angle),
      );
      canvas.translate(pos.dx, pos.dy);
      canvas.rotate(angle + (flip ? -math.pi / 2 : math.pi / 2));
      tp.paint(canvas, Offset(-tp.width / 2, -tp.height / 2));
      canvas.restore();
    }
  }

  void _drawStar(Canvas canvas, Offset c, double radius) {
    final Path path = Path();
    const int points = 5;
    for (int i = 0; i < points * 2; i++) {
      final double rr = i.isEven ? radius : radius * 0.42;
      final double a = -math.pi / 2 + i * math.pi / points;
      final Offset p = Offset(c.dx + rr * math.cos(a), c.dy + rr * math.sin(a));
      i == 0 ? path.moveTo(p.dx, p.dy) : path.lineTo(p.dx, p.dy);
    }
    path.close();
    canvas.drawPath(path, Paint()..color = color..isAntiAlias = true);
  }

  @override
  bool shouldRepaint(_EmblemPainter old) => old.color != color;
}
