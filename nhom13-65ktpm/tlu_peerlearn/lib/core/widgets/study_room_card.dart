import 'package:flutter/material.dart';
import '../../features/room_matching/domain/study_room.dart';

class StudyRoomCard extends StatelessWidget {
  final StudyRoom room;
  final Color? customColor;
  final VoidCallback onTap;

  const StudyRoomCard({
    super.key,
    required this.room,
    this.customColor,
    required this.onTap,
  });

  static const List<Color> palette = [
    Color(0xFF1D4ED8),
    Color(0xFF3949AB),
    Color(0xFF00897B),
    Color(0xFF2E7D32),
    Color(0xFFEF6C00),
    Color(0xFF7B1FA2),
  ];

  static Color colorForRoom(String roomId, {Color? override}) {
    return override ?? palette[roomId.hashCode.abs() % palette.length];
  }

  @override
  Widget build(BuildContext context) {
    final roomColor = colorForRoom(room.id, override: customColor);
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: roomColor.withValues(alpha: 0.14),
          child: Icon(Icons.meeting_room_rounded, color: roomColor),
        ),
        title: Text(
          room.name,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: roomColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(8),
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
        trailing: const Icon(Icons.chevron_right_rounded),
        onTap: onTap,
      ),
    );
  }
}

