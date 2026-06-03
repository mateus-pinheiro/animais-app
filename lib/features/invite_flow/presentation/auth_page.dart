import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router/routes.dart';
import '../../../core/di/injection.dart';
import '../../../core/l10n/l10n_extension.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/brand_emblem.dart';
import '../../../core/widgets/stamp_button.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/domain/auth_repository.dart';
import 'widgets/flow_scaffold.dart';

/// 3.8 — phone + OTP auth (mock). The social buttons from the mockups are
/// intentionally replaced by phone/OTP per the spec.
class AuthPage extends StatefulWidget {
  const AuthPage({
    super.key,
    required this.token,
    required this.animalName,
    required this.animalId,
  });

  final String token;
  final String animalName;
  final String animalId;

  @override
  State<AuthPage> createState() => _AuthPageState();
}

enum _Step { phone, otp }

class _AuthPageState extends State<AuthPage> {
  final AuthRepository _auth = getIt<AuthRepository>();
  final TextEditingController _phone = TextEditingController();
  final TextEditingController _otp = TextEditingController();

  _Step _step = _Step.phone;
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _phone.dispose();
    _otp.dispose();
    super.dispose();
  }

  bool get _phoneValid => _phone.text.trim().length >= 8;
  bool get _otpValid => RegExp(r'^\d{4,6}$').hasMatch(_otp.text.trim());

  Future<void> _sendCode() async {
    if (!_phoneValid || _busy) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    await _auth.requestOtp(_phone.text.trim());
    if (!mounted) return;
    setState(() {
      _busy = false;
      _step = _Step.otp;
    });
  }

  Future<void> _verify() async {
    if (!_otpValid || _busy) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    final bool ok = await _auth.verifyOtp(phone: _phone.text.trim(), code: _otp.text.trim());
    if (!mounted) return;
    if (ok) {
      context.go(
        '${Routes.welcomeFor(widget.token)}?animal=${Uri.encodeComponent(widget.animalName)}&animalId=${widget.animalId}',
      );
    } else {
      setState(() {
        _busy = false;
        _error = 'Código não colou. Tenta de novo.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final AppL10n l10n = context.l10n;
    final bool onPhone = _step == _Step.phone;
    return FlowScaffold(
      showBack: true,
      footer: l10n.authFooter,
      bottom: StampButton(
        label: onPhone ? l10n.authPhoneButton : l10n.authOtpButton,
        enabled: onPhone ? _phoneValid : _otpValid,
        onPressed: _busy ? null : (onPhone ? _sendCode : _verify),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          const SizedBox(height: 16),
          const BrandEmblem(size: 72, tilt: -3),
          const SizedBox(height: 22),
          Text(l10n.authTitle, textAlign: TextAlign.center, style: AppTypography.display(32)),
          const SizedBox(height: 12),
          Text(
            onPhone
                ? l10n.authSubtitle(widget.animalName)
                : l10n.authOtpSent(_phone.text.trim()),
            textAlign: TextAlign.center,
            style: AppTypography.hanken(fontSize: 15, color: AppColors.inkMuted, height: 1.4),
          ),
          const SizedBox(height: 28),
          if (onPhone)
            _field(
              controller: _phone,
              hint: l10n.authPhoneHint,
              keyboardType: TextInputType.phone,
              onSubmit: _sendCode,
            )
          else
            _field(
              controller: _otp,
              hint: l10n.authOtpHint,
              keyboardType: TextInputType.number,
              inputFormatters: <TextInputFormatter>[
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(6),
              ],
              onSubmit: _verify,
            ),
          if (_error != null) ...<Widget>[
            const SizedBox(height: 12),
            Text(_error!, style: AppTypography.hanken(fontSize: 13, color: AppColors.vermelhao)),
          ],
        ],
      ),
    );
  }

  Widget _field({
    required TextEditingController controller,
    required String hint,
    required TextInputType keyboardType,
    required VoidCallback onSubmit,
    List<TextInputFormatter>? inputFormatters,
  }) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      autofocus: true,
      inputFormatters: inputFormatters,
      textAlign: TextAlign.center,
      onChanged: (_) => setState(() {}),
      onSubmitted: (_) => onSubmit(),
      style: AppTypography.hanken(fontSize: 18, fontWeight: FontWeight.w700),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: AppTypography.hanken(fontSize: 18, color: AppColors.inkMuted),
        contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: AppColors.tinta, width: 1.5),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: AppColors.vermelhao, width: 2),
        ),
      ),
    );
  }
}
