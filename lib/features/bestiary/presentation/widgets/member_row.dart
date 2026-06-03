import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/state_colors.dart';
import '../../../../core/widgets/member_avatar.dart';
import '../../../../core/widgets/paw_badge.dart';
import '../../../../core/widgets/stamp_chip.dart';
import '../../../catalog/domain/animal_state.dart';
import '../../../member/domain/member.dart';

/// One row in the bestiary list: avatar, animal name + #number, real name,
/// state chip, and the paw badge.
class MemberRow extends StatelessWidget {
  const MemberRow({super.key, required this.member, required this.state});

  final Member member;
  final AnimalState? state;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          MemberAvatar(tint: Color(member.avatarColorValue), size: 56),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: <Widget>[
                    Flexible(
                      child: Text(
                        member.animalName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.archivo(fontSize: 19, fontWeight: FontWeight.w800),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '#${member.memberNumber.toString().padLeft(3, '0')}',
                      style: AppTypography.hanken(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: AppColors.inkMuted,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  member.realName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.hanken(fontSize: 14, color: AppColors.inkMuted),
                ),
                const SizedBox(height: 8),
                if (state != null)
                  StampChip(label: state!.name, color: StateColors.of(state!.id)),
              ],
            ),
          ),
          const SizedBox(width: 12),
          PawBadge(count: member.pawCount),
        ],
      ),
    );
  }
}
