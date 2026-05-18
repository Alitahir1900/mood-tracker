import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../models/mood_entry.dart';

class MoodFace extends StatelessWidget {
  const MoodFace({
    super.key,
    required this.mood,
    required this.accentColor,
    this.size = 72,
  });

  final MoodType mood;
  final Color accentColor;
  final double size;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size.square(size),
      painter: MoodFacePainter(mood: mood, accentColor: accentColor),
    );
  }
}

class MoodFacePainter extends CustomPainter {
  MoodFacePainter({required this.mood, required this.accentColor});

  final MoodType mood;
  final Color accentColor;

  @override
  void paint(Canvas canvas, Size size) {
    final Offset center = Offset(size.width / 2, size.height / 2);
    final double radius = size.width * 0.45;

    final Paint facePaint = Paint()
      ..color = accentColor.withValues(alpha: 0.18)
      ..style = PaintingStyle.fill;

    final Paint strokePaint = Paint()
      ..color = accentColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.05
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, facePaint);
    canvas.drawCircle(center, radius, strokePaint);

    _drawEyes(canvas, size, strokePaint);
    _drawEyebrows(canvas, size, strokePaint);
    _drawMouth(canvas, size, strokePaint);
  }

  void _drawEyes(Canvas canvas, Size size, Paint strokePaint) {
    final Paint eyePaint = Paint()
      ..color = strokePaint.color
      ..style = PaintingStyle.fill;

    final Offset leftEye = Offset(size.width * 0.36, size.height * 0.42);
    final Offset rightEye = Offset(size.width * 0.64, size.height * 0.42);

    if (mood == MoodType.happy) {
      canvas.drawCircle(leftEye, size.width * 0.04, eyePaint);
      canvas.drawCircle(rightEye, size.width * 0.04, eyePaint);
      return;
    }

    if (mood == MoodType.neutral) {
      final double eyeHalf = size.width * 0.045;
      canvas.drawLine(
        leftEye.translate(-eyeHalf, 0),
        leftEye.translate(eyeHalf, 0),
        strokePaint,
      );
      canvas.drawLine(
        rightEye.translate(-eyeHalf, 0),
        rightEye.translate(eyeHalf, 0),
        strokePaint,
      );
      return;
    }

    final Path leftEyePath = Path()
      ..moveTo(leftEye.dx - size.width * 0.05, leftEye.dy - size.height * 0.015)
      ..lineTo(
        leftEye.dx + size.width * 0.05,
        leftEye.dy + size.height * 0.015,
      );

    final Path rightEyePath = Path()
      ..moveTo(
        rightEye.dx - size.width * 0.05,
        rightEye.dy + size.height * 0.015,
      )
      ..lineTo(
        rightEye.dx + size.width * 0.05,
        rightEye.dy - size.height * 0.015,
      );

    canvas.drawPath(leftEyePath, strokePaint);
    canvas.drawPath(rightEyePath, strokePaint);
  }

  void _drawEyebrows(Canvas canvas, Size size, Paint strokePaint) {
    final double y = size.height * 0.29;

    if (mood == MoodType.happy) {
      canvas.drawLine(
        Offset(size.width * 0.27, y),
        Offset(size.width * 0.44, y - size.height * 0.03),
        strokePaint,
      );
      canvas.drawLine(
        Offset(size.width * 0.56, y - size.height * 0.03),
        Offset(size.width * 0.73, y),
        strokePaint,
      );
      return;
    }

    if (mood == MoodType.neutral) {
      canvas.drawLine(
        Offset(size.width * 0.27, y),
        Offset(size.width * 0.44, y),
        strokePaint,
      );
      canvas.drawLine(
        Offset(size.width * 0.56, y),
        Offset(size.width * 0.73, y),
        strokePaint,
      );
      return;
    }

    canvas.drawLine(
      Offset(size.width * 0.27, y - size.height * 0.03),
      Offset(size.width * 0.44, y),
      strokePaint,
    );
    canvas.drawLine(
      Offset(size.width * 0.56, y),
      Offset(size.width * 0.73, y - size.height * 0.03),
      strokePaint,
    );
  }

  void _drawMouth(Canvas canvas, Size size, Paint strokePaint) {
    final Rect smileRect = Rect.fromCenter(
      center: Offset(size.width * 0.5, size.height * 0.64),
      width: size.width * 0.35,
      height: size.height * 0.2,
    );

    if (mood == MoodType.happy) {
      canvas.drawArc(smileRect, 0, math.pi, false, strokePaint);
      return;
    }

    if (mood == MoodType.neutral) {
      canvas.drawLine(
        Offset(size.width * 0.35, size.height * 0.66),
        Offset(size.width * 0.65, size.height * 0.66),
        strokePaint,
      );
      return;
    }

    final Rect sadRect = Rect.fromCenter(
      center: Offset(size.width * 0.5, size.height * 0.77),
      width: size.width * 0.35,
      height: size.height * 0.2,
    );
    canvas.drawArc(sadRect, math.pi, math.pi, false, strokePaint);
  }

  @override
  bool shouldRepaint(covariant MoodFacePainter oldDelegate) {
    return oldDelegate.mood != mood || oldDelegate.accentColor != accentColor;
  }
}
