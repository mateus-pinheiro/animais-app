import 'package:flutter/widgets.dart';

import '../../l10n/app_localizations.dart';

/// Non-null shortcut for the generated localizations.
extension L10nX on BuildContext {
  AppL10n get l10n => AppL10n.of(this)!;
}
