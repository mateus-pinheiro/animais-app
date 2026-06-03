import 'package:flutter/material.dart';

import '../../../../core/l10n/l10n_extension.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/state_colors.dart';
import '../../../../core/widgets/stamp_chip.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../catalog/domain/animal_state.dart';

/// Bottom sheet "Tá como?" — pick your estado animal from the full catalog.
/// Returns the chosen state id, or null if dismissed.
Future<String?> showStatusSheet(
  BuildContext context, {
  required List<AnimalState> states,
  required String currentStateId,
}) {
  return showModalBottomSheet<String>(
    context: context,
    backgroundColor: AppColors.paper,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
    ),
    builder: (BuildContext ctx) =>
        _StatusSheet(states: states, currentStateId: currentStateId),
  );
}

class _StatusSheet extends StatelessWidget {
  const _StatusSheet({required this.states, required this.currentStateId});

  final List<AnimalState> states;
  final String currentStateId;

  @override
  Widget build(BuildContext context) {
    final AppL10n l10n = context.l10n;
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(l10n.statusSheetTitle, style: AppTypography.display(30)),
            const SizedBox(height: 8),
            Text(
              l10n.statusSheetSubtitle,
              style: AppTypography.hanken(fontSize: 14, color: AppColors.inkMuted, height: 1.35),
            ),
            const SizedBox(height: 20),
            Flexible(
              child: SingleChildScrollView(
                child: Wrap(
                  spacing: 10,
                  runSpacing: 12,
                  children: <Widget>[
                    for (final AnimalState s in states)
                      StampChip(
                        label: s.name,
                        color: StateColors.of(s.id),
                        filled: s.id == currentStateId,
                        onTap: () => Navigator.of(context).pop(s.id),
                        fontSize: 13,
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
