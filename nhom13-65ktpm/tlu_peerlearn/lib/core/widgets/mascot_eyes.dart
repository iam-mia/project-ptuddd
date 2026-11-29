import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// Đôi mắt linh vật hoạt hình đặc trưng cho giao diện TLU PeerLearn.
class MascotEyes extends StatelessWidget {
  final double size;
  final bool showSmile;

  const MascotEyes({
    super.key,
    this.size = 44,
    this.showSmile = true,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size * (showSmile ? 0.72 : 0.56),
      child: CustomPaint(
        painter: _MascotEyesPainter(showSmile: showSmile),
      ),
    );
  }
}

class _MascotEyesPainter extends CustomPainter {
  final bool showSmile;

  _MascotEyesPainter({required this.showSmile});

  @override
  void paint(Canvas canvas, Size size) {
    final eyeRadius = size.width * 0.23;
    final leftCenter = Offset(size.width * 0.29, size.height * (showSmile ? 0.42 : 0.5));
    final rightCenter = Offset(size.width * 0.71, size.height * (showSmile ? 0.42 : 0.5));

    final whitePaint = Paint()..color = Colors.white;
    final outlinePaint = Paint()
      ..color = AppColors.inkDark
      ..style = PaintingStyle.stroke
      ..strokeWidth = (size.width * 0.045).clamp(1.2, 2.8);
    final pupilPaint = Paint()..color = AppColors.inkDark;
    final lashPaint = Paint()
      ..color = AppColors.inkDark
      ..strokeWidth = (size.width * 0.038).clamp(1.0, 2.2)
      ..strokeCap = StrokeCap.round;

    for (final center in [leftCenter, rightCenter]) {
      // Lông mi nhỏ phía trên
      for (final angle in [-0.45, 0.0, 0.45]) {
        final start = Offset(
          center.dx + (eyeRadius * 0.9) * _sin(angle),
          center.dy - (eyeRadius * 0.9) * _cos(angle),
        );
        final end = Offset(
          center.dx + (eyeRadius * 1.25) * _sin(angle),
          center.dy - (eyeRadius * 1.25) * _cos(angle),
        );
        canvas.drawLine(start, end, lashPaint);
      }

      canvas.drawCircle(center, eyeRadius, whitePaint);
      canvas.drawCircle(center, eyeRadius, outlinePaint);

      final pupilOffset = Offset(center.dx + eyeRadius * 0.14, center.dy + eyeRadius * 0.1);
      canvas.drawCircle(pupilOffset, eyeRadius * 0.54, pupilPaint);
      canvas.drawCircle(
        Offset(pupilOffset.dx - eyeRadius * 0.22, pupilOffset.dy - eyeRadius * 0.22),
        eyeRadius * 0.16,
        whitePaint,
      );
    }

    if (showSmile) {
      final smilePaint = Paint()
        ..color = AppColors.inkDark
        ..style = PaintingStyle.stroke
        ..strokeWidth = (size.width * 0.04).clamp(1.2, 2.4)
        ..strokeCap = StrokeCap.round;
      final rect = Rect.fromCenter(
        center: Offset(size.width * 0.5, size.height * 0.74),
        width: size.width * 0.22,
        height: size.height * 0.18,
      );
      canvas.drawArc(rect, 0.15, 2.8, false, smilePaint);
    }
  }

  double _sin(double x) {
    // Taylor approximation is sufficient for small lash angles
    return x - (x * x * x) / 6;
  }

  double _cos(double x) {
    return 1 - (x * x) / 2;
  }

  @override
  bool shouldRepaint(covariant _MascotEyesPainter oldDelegate) =>
      oldDelegate.showSmile != showSmile;
}

/// Huy hiệu tròn linh vật dùng cho Avatar / Splash / Onboarding.
class MascotAvatar extends StatelessWidget {
  final Color color;
  final double size;

  const MascotAvatar({
    super.key,
    this.color = AppColors.coral,
    this.size = 64,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.inkDark.withValues(alpha: 0.12), width: 2),
      ),
      alignment: Alignment.center,
      child: MascotEyes(size: size * 0.62, showSmile: true),
    );
  }
}
