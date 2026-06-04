import 'dart:math' as math;

import 'package:flutter/material.dart';

/// Gently and continuously "vibrates" its child — a small looping rotation
/// (and optional scale pulse). Used to give the stamp logo and primary button
/// a little life on the invite opening screen.
class Wobble extends StatefulWidget {
  const Wobble({
    super.key,
    required this.child,
    this.rotationDegrees = 2.0,
    this.scaleAmount = 0.0,
    this.period = const Duration(milliseconds: 1100),
  });

  final Widget child;

  /// Peak rotation either side of center, in degrees.
  final double rotationDegrees;

  /// Peak extra scale (e.g. 0.03 → pulses up to 1.03).
  final double scaleAmount;

  final Duration period;

  @override
  State<Wobble> createState() => _WobbleState();
}

class _WobbleState extends State<Wobble> with SingleTickerProviderStateMixin {
  late final AnimationController _controller =
      AnimationController(vsync: this, duration: widget.period)..repeat(reverse: true);

  late final Animation<double> _t =
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _t,
      builder: (BuildContext context, Widget? child) {
        // Map 0..1 to -1..1 so the motion swings both ways around center.
        final double swing = (_t.value * 2) - 1;
        final double angle = swing * widget.rotationDegrees * math.pi / 180;
        final double scale = 1 + (_t.value * widget.scaleAmount);
        return Transform.rotate(
          angle: angle,
          child: Transform.scale(scale: scale, child: child),
        );
      },
      child: widget.child,
    );
  }
}
