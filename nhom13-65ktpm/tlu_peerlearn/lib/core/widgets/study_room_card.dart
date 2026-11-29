import 'package:flutter/material.dart';
import '../../features/room_matching/domain/study_room.dart';
import '../theme/app_theme.dart';
import 'mascot_eyes.dart';

class StudyRoomCard extends StatelessWidget {
  final StudyRoom room;
  final Color? customColor;
  final VoidCallback onTap;
  final bool isGridTile;
  final double? progress;

  const StudyRoomCard({
    super.key,
    required this.room,
    this.customColor,
    required this.onTap,
    this.isGridTile = false,
    this.progress,
  });

  static const List<Color> palette = AppColors.subjectPalette;

  static Color colorForRoom(String roomId, {Color? override}) {
    return override ?? palette[roomId.hashCode.abs() % palette.length];
  }

  @override
  Widget build(BuildContext context) {
    final roomColor = colorForRoom(room.id, override: customColor);

    if (isGridTile) {
      return InkWell(
        borderRadius: BorderRadius.circular(22),
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.cardWhite,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: AppColors.warmBorder),
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                height: 62,
                padding: const EdgeInsets.symmetric(horizontal: 14),
                decoration: BoxDecoration(color: roomColor),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const MascotEyes(size: 36, showSmile: false),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.24),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        room.roomCode,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        room.name,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 14,
                          color: AppColors.inkDark,
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(999),
                            child: LinearProgressIndicator(
                              value: progress ?? 0.45,
                              minHeight: 6,
                              backgroundColor: AppColors.creamSurface,
                              valueColor: AlwaysStoppedAnimation<Color>(roomColor),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            room.description?.isNotEmpty == true
                                ? room.description!
                                : 'Phòng học nhóm TLU',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 11,
                              color: AppColors.inkMuted,
                            ),
                          ),
                        ],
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

    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        leading: Container(
          width: 46,
          height: 46,
          decoration: BoxDecoration(
            color: roomColor,
            borderRadius: BorderRadius.circular(14),
          ),
          alignment: Alignment.center,
          child: const MascotEyes(size: 28, showSmile: false),
        ),
        title: Text(
          room.name,
          style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.inkDark),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                decoration: BoxDecoration(
                  color: roomColor.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  'Mã phòng: ${room.roomCode}',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: roomColor,
                  ),
                ),
              ),
            ],
          ),
        ),
        trailing: const Icon(Icons.chevron_right_rounded, color: AppColors.inkMuted),
        onTap: onTap,
      ),
    );
  }
}
