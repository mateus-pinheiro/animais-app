import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router/routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';

/// Mock-only launcher so every invite-flow screen and edge state is reachable
/// without a real deep link. Not a product screen.
class FlowsPage extends StatelessWidget {
  const FlowsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<(String, String)> entries = <(String, String)>[
      ('Abrir convite (válido)', Routes.inviteFor('demo')),
      ('Convite expirado', Routes.inviteFor('expired')),
      ('Convite já usado', Routes.inviteFor('used')),
      ('Já é membro', Routes.inviteFor('member')),
      ('Link inválido', Routes.inviteFor('invalid')),
    ];

    return Scaffold(
      backgroundColor: AppColors.paper,
      appBar: AppBar(
        title: Text('Fluxos & estados', style: AppTypography.archivo(fontSize: 20, fontWeight: FontWeight.w800)),
      ),
      body: SafeArea(
        child: ListView.separated(
          padding: const EdgeInsets.all(20),
          itemCount: entries.length,
          separatorBuilder: (BuildContext _, int _) => const SizedBox(height: 12),
          itemBuilder: (BuildContext context, int i) {
            final (String label, String path) = entries[i];
            return InkWell(
              onTap: () => context.push(path),
              borderRadius: BorderRadius.circular(16),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.tinta, width: 1.5),
                ),
                child: Row(
                  children: <Widget>[
                    Expanded(
                      child: Text(label, style: AppTypography.hanken(fontSize: 16, fontWeight: FontWeight.w700)),
                    ),
                    const Icon(Icons.chevron_right_rounded, color: AppColors.inkMuted),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
