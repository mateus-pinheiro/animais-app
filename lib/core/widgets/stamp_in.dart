import 'dart:math' as math;

import 'package:flutter/material.dart';

/// Plays a "rubber stamp slam" entrance once on mount: the child drops in from
/// larger and faint, overshoots slightly smaller on impact, then settles —
/// like a carimbo being pressed onto the page.
class StampIn extends StatefulWidget {
  const StampIn({
    super.key,
    required this.child,
    this.delay = Duration.zero,
    this.duration = const Duration(milliseconds: 520),
    this.settleTiltDegrees = -1.5,
  });

  final Widget child;
  final Duration delay;
  final Duration duration;

  /// Final resting tilt — the stamp lands a touch crooked.
  final double settleTiltDegrees;

  @override
  State<StampIn> createState() => _StampInState();
}

class _StampInState extends State<StampIn> with SingleTickerProviderStateMixin {
  late final AnimationController _controller =
      AnimationController(vsync: this, duration: widget.duration);

  late final Animation<double> _scale = TweenSequence<double>(<TweenSequenceItem<double>>[
    // Drop in from large.
    TweenSequenceItem<double>(
      tween: Tween<double>(begin: 1.6, end: 0.94).chain(CurveTween(curve: Curves.easeIn)),
      weight: 60,
    ),
    // Bounce back up to rest.
    TweenSequenceItem<double>(
      tween: Tween<double>(begin: 0.94, end: 1.0).chain(CurveTween(curve: Curves.easeOut)),
      weight: 40,
    ),
  ]).animate(_controller);

  late final Animation<double> _opacity = CurvedAnimation(
    parent: _controller,
    curve: const Interval(0.0, 0.35, curve: Curves.easeOut),
  );

  late final Animation<double> _tilt = Tween<double>(begin: 4, end: widget.settleTiltDegrees)
      .animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

  @override
  void initState() {
    super.initState();
    Future<void>.delayed(widget.delay, () {
      if (mounted) _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (BuildContext context, Widget? child) {
        return Opacity(
          opacity: _opacity.value,
          child: Transform.rotate(
            angle: _tilt.value * math.pi / 180,
            child: Transform.scale(scale: _scale.value, child: child),
          ),
        );
      },
      child: widget.child,
    );
  }
}
