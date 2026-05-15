import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../core/constants/app_colors.dart';
import '../models/mood_type.dart';

/// Draws mood expressions with [Canvas] primitives only (no images/icons).
class MoodFacePainter extends CustomPainter {
  MoodFacePainter({
    required this.mood,
    this.faceColor = AppColors.faceFill,
    this.featureColor = AppColors.faceFeature,
    this.highlight = 1,
  });

  final MoodType mood;
  final Color faceColor;
  final Color featureColor;
  final double highlight;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width, size.height) * 0.45;

    _drawFace(canvas, center, radius);
    _drawEyes(canvas, center, radius);
    _drawEyebrows(canvas, center, radius);
    _drawMouth(canvas, center, radius);
  }

  void _drawFace(Canvas canvas, Offset center, double radius) {
    final paint = Paint()
      ..color = faceColor
      ..style = PaintingStyle.fill;
    canvas.drawCircle(center, radius, paint);

    final stroke = Paint()
      ..color = AppColors.withAlphaFactor(
        featureColor,
        AppColors.faceOutlineAlpha,
      )
      ..style = PaintingStyle.stroke
      ..strokeWidth = radius * 0.06;
    canvas.drawCircle(center, radius, stroke);
  }

  void _drawEyes(Canvas canvas, Offset center, double radius) {
    final eyePaint = Paint()
      ..color = featureColor
      ..style = PaintingStyle.fill;

    final eyeOffsetX = radius * 0.38;
    final eyeOffsetY = radius * -0.08;
    final eyeRadius = radius * 0.11 * highlight;

    canvas.drawCircle(
      center + Offset(-eyeOffsetX, eyeOffsetY),
      eyeRadius,
      eyePaint,
    );
    canvas.drawCircle(
      center + Offset(eyeOffsetX, eyeOffsetY),
      eyeRadius,
      eyePaint,
    );
  }

  void _drawEyebrows(Canvas canvas, Offset center, double radius) {
    final browPaint = Paint()
      ..color = featureColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = radius * 0.07 * highlight
      ..strokeCap = StrokeCap.round;

    final browY = radius * -0.32;
    final browSpan = radius * 0.28;

    switch (mood) {
      case MoodType.happy:
        _drawArcBrow(
          canvas,
          center + Offset(-radius * 0.38, browY),
          browSpan,
          -math.pi * 0.15,
          math.pi * 0.35,
          browPaint,
        );
        _drawArcBrow(
          canvas,
          center + Offset(radius * 0.38, browY),
          browSpan,
          math.pi * 0.65,
          math.pi * 0.35,
          browPaint,
        );
      case MoodType.neutral:
        canvas.drawLine(
          center + Offset(-radius * 0.55, browY),
          center + Offset(-radius * 0.2, browY),
          browPaint,
        );
        canvas.drawLine(
          center + Offset(radius * 0.2, browY),
          center + Offset(radius * 0.55, browY),
          browPaint,
        );
      case MoodType.sad:
        _drawArcBrow(
          canvas,
          center + Offset(-radius * 0.38, browY + radius * 0.04),
          browSpan,
          math.pi * 0.85,
          math.pi * 0.35,
          browPaint,
        );
        _drawArcBrow(
          canvas,
          center + Offset(radius * 0.38, browY + radius * 0.04),
          browSpan,
          -math.pi * 0.2,
          math.pi * 0.35,
          browPaint,
        );
    }
  }

  void _drawArcBrow(
    Canvas canvas,
    Offset center,
    double radius,
    double startAngle,
    double sweep,
    Paint paint,
  ) {
    final rect = Rect.fromCircle(center: center, radius: radius);
    canvas.drawArc(rect, startAngle, sweep, false, paint);
  }

  void _drawMouth(Canvas canvas, Offset center, double radius) {
    final mouthPaint = Paint()
      ..color = featureColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = radius * 0.09 * highlight
      ..strokeCap = StrokeCap.round;

    final mouthCenter = center + Offset(0, radius * 0.28);
    final mouthRadius = radius * 0.42;

    switch (mood) {
      case MoodType.happy:
        final rect = Rect.fromCenter(
          center: mouthCenter + Offset(0, -mouthRadius * 0.35),
          width: mouthRadius * 1.6,
          height: mouthRadius * 1.1,
        );
        canvas.drawArc(rect, math.pi * 0.12, math.pi * 0.76, false, mouthPaint);
      case MoodType.neutral:
        canvas.drawLine(
          mouthCenter + Offset(-mouthRadius * 0.55, 0),
          mouthCenter + Offset(mouthRadius * 0.55, 0),
          mouthPaint,
        );
      case MoodType.sad:
        final rect = Rect.fromCenter(
          center: mouthCenter + Offset(0, mouthRadius * 0.35),
          width: mouthRadius * 1.6,
          height: mouthRadius * 1.1,
        );
        canvas.drawArc(rect, math.pi * 1.12, math.pi * 0.76, false, mouthPaint);

        final tearPaint = Paint()
          ..color = AppColors.sadTear
          ..style = PaintingStyle.fill;
        final tearPath = Path()
          ..moveTo(center.dx + radius * 0.42, center.dy + radius * 0.05)
          ..quadraticBezierTo(
            center.dx + radius * 0.48,
            center.dy + radius * 0.22,
            center.dx + radius * 0.42,
            center.dy + radius * 0.28,
          )
          ..quadraticBezierTo(
            center.dx + radius * 0.36,
            center.dy + radius * 0.22,
            center.dx + radius * 0.42,
            center.dy + radius * 0.05,
          );
        canvas.drawPath(tearPath, tearPaint);
    }
  }

  @override
  bool shouldRepaint(covariant MoodFacePainter oldDelegate) {
    return oldDelegate.mood != mood ||
        oldDelegate.faceColor != faceColor ||
        oldDelegate.featureColor != featureColor ||
        oldDelegate.highlight != highlight;
  }
}
