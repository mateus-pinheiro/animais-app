import 'package:flutter/material.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../invite/domain/invite.dart';
import '../../../invite/domain/invite_repository.dart';

/// Resolves an invite [token] and hands the [Invite] to [builder]. Keeps each
/// flow screen deep-link addressable by token.
class InviteBuilder extends StatefulWidget {
  const InviteBuilder({super.key, required this.token, required this.builder});

  final String token;
  final Widget Function(BuildContext context, Invite invite) builder;

  @override
  State<InviteBuilder> createState() => _InviteBuilderState();
}

class _InviteBuilderState extends State<InviteBuilder> {
  late final Future<Invite> _future =
      getIt<InviteRepository>().getInvite(widget.token);

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Invite>(
      future: _future,
      builder: (BuildContext context, AsyncSnapshot<Invite> snap) {
        if (!snap.hasData) {
          return const Scaffold(
            backgroundColor: AppColors.paper,
            body: Center(child: CircularProgressIndicator(color: AppColors.vermelhao)),
          );
        }
        return widget.builder(context, snap.data!);
      },
    );
  }
}
