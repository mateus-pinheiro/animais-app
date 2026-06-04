import 'package:flutter/material.dart';

import '../../../../core/l10n/l10n_extension.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../l10n/app_localizations.dart';

/// Blocking dialog shown on the first arrival at the home: the club needs your
/// real name before it lets you loose. Cannot be dismissed without a name.
Future<String?> showNameDialog(BuildContext context) {
  return showDialog<String>(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext ctx) => const _NameDialog(),
  );
}

class _NameDialog extends StatefulWidget {
  const _NameDialog();

  @override
  State<_NameDialog> createState() => _NameDialogState();
}

class _NameDialogState extends State<_NameDialog> {
  final TextEditingController _controller = TextEditingController();
  bool _valid = false;

  @override
  void initState() {
    super.initState();
    _controller.addListener(() {
      final bool next = _controller.text.trim().length >= 2;
      if (next != _valid) setState(() => _valid = next);
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    if (_valid) Navigator.of(context).pop(_controller.text.trim());
  }

  @override
  Widget build(BuildContext context) {
    final AppL10n l10n = context.l10n;
    return PopScope(
      canPop: false,
      child: Dialog(
        backgroundColor: AppColors.paper,
        insetPadding: const EdgeInsets.symmetric(horizontal: 28),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
          side: const BorderSide(color: AppColors.tinta, width: 2),
        ),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(l10n.nameDialogTitle, style: AppTypography.display(28)),
              const SizedBox(height: 8),
              Text(
                l10n.nameDialogBody,
                style: AppTypography.hanken(fontSize: 14, color: AppColors.inkMuted, height: 1.35),
              ),
              const SizedBox(height: 18),
              TextField(
                controller: _controller,
                autofocus: true,
                textInputAction: TextInputAction.done,
                onSubmitted: (_) => _submit(),
                style: AppTypography.hanken(fontSize: 16, fontWeight: FontWeight.w600),
                decoration: InputDecoration(
                  hintText: l10n.nameDialogHint,
                  hintStyle: AppTypography.hanken(fontSize: 16, color: AppColors.inkMuted),
                  filled: true,
                  fillColor: Colors.transparent,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(100),
                    borderSide: const BorderSide(color: AppColors.tinta, width: 1.5),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(100),
                    borderSide: const BorderSide(color: AppColors.vermelhao, width: 2),
                  ),
                ),
              ),
              const SizedBox(height: 18),
              AppButton(
                label: l10n.nameDialogButton,
                variant: AppButtonVariant.dark,
                enabled: _valid,
                onPressed: _submit,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
