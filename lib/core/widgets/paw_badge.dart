import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_typography.dart';

/// The little "patinha" badge on each member row: a paw glyph over a number.
/// Meaning TBD — mocked as a placeholder count.
class PawBadge extends StatelessWidget {
  const PawBadge({super.key, required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.tinta, width: 1.5),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          const Text('🐾', style: TextStyle(fontSize: 13, height: 1)),
          const SizedBox(height: 1),
          Text('$count', style: AppTypography.archivo(fontSize: 14, fontWeight: FontWeight.w800)),
        ],
      ),
    );
  }
}
