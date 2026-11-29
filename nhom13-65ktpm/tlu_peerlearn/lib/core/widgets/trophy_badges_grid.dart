import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class TrophyBadgeItem {
  final String label;
  final IconData icon;
  final Color color;
  final bool unlocked;

  const TrophyBadgeItem({
    required this.label,
    required this.icon,
    required this.color,
    this.unlocked = false,
  });
}

/// Lưới 4 ô huy hiệu gamification (Trophy case / Badges earned).
class TrophyBadgesGrid extends StatelessWidget {
  final List<TrophyBadgeItem> badges;

  const TrophyBadgesGrid({
    super.key,
    this.badges = defaultBadges,
  });

  static const List<TrophyBadgeItem> defaultBadges = [
    TrophyBadgeItem(
      label: 'Chăm chỉ',
      icon: Icons.workspace_premium_rounded,
      color: AppColors.subjectBlue,
      unlocked: true,
    ),
    TrophyBadgeItem(
      label: 'Chuỗi học',
      icon: Icons.local_fire_department_rounded,
      color: AppColors.subjectAmber,
      unlocked: true,
    ),
    TrophyBadgeItem(
      label: 'Xuất sắc',
      icon: Icons.star_rounded,
      color: AppColors.subjectPink,
      unlocked: true,
    ),
    TrophyBadgeItem(
      label: 'Bậc thầy',
      icon: Icons.lock_outline_rounded,
      color: AppColors.inkMuted,
      unlocked: false,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (int i = 0; i < badges.length; i++) ...[
          Expanded(child: _BadgeTile(item: badges[i])),
          if (i < badges.length - 1) const SizedBox(width: 10),
        ],
      ],
    );
  }
}

class _BadgeTile extends StatelessWidget {
  final TrophyBadgeItem item;

  const _BadgeTile({required this.item});

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: item.unlocked ? item.label : '${item.label} (Chưa mở khóa)',
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 6),
        decoration: BoxDecoration(
          color: item.unlocked ? AppColors.cardWhite : AppColors.creamSurface,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: item.unlocked ? AppColors.warmBorder : Colors.transparent,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: item.unlocked
                    ? item.color.withValues(alpha: 0.14)
                    : Colors.grey.shade300.withValues(alpha: 0.6),
                shape: BoxShape.circle,
              ),
              child: Icon(
                item.icon,
                color: item.unlocked ? item.color : Colors.grey.shade500,
                size: 20,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              item.label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: item.unlocked ? AppColors.inkDark : AppColors.inkMuted,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
