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

    final eyeOffsetX = radius * 0.36;
    final eyeOffsetY = radius * -0.06;
    final eyeRadius = radius * 0.1 * highlight;

    if (mood == MoodType.happy) {
      _drawHappyEye(
        canvas,
        center + Offset(-eyeOffsetX, eyeOffsetY),
        eyeRadius,
        eyePaint,
      );
      _drawHappyEye(
        canvas,
        center + Offset(eyeOffsetX, eyeOffsetY),
        eyeRadius,
        eyePaint,
        mirror: true,
      );
      return;
    }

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

  void _drawHappyEye(
    Canvas canvas,
    Offset center,
    double radius,
    Paint paint, {
    bool mirror = false,
  }) {
    final sign = mirror ? -1.0 : 1.0;
    final path = Path()
      ..moveTo(center.dx - sign * radius * 1.1, center.dy)
      ..quadraticBezierTo(
        center.dx,
        center.dy - radius * 1.4,
        center.dx + sign * radius * 1.1,
        center.dy,
      );
    final arcPaint = Paint()
      ..color = paint.color
      ..style = PaintingStyle.stroke
      ..strokeWidth = radius * 0.55
      ..strokeCap = StrokeCap.round;
    canvas.drawPath(path, arcPaint);
  }

  void _drawEyebrows(Canvas canvas, Offset center, double radius) {
    final browPaint = Paint()
      ..color = featureColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = radius * 0.065 * highlight
      ..strokeCap = StrokeCap.round;

    final browY = radius * -0.3;

    switch (mood) {
      case MoodType.happy:
        _drawHappyEyebrow(
          canvas,
          from: center + Offset(-radius * 0.58, browY + radius * 0.02),
          to: center + Offset(-radius * 0.2, browY - radius * 0.06),
          paint: browPaint,
        );
        _drawHappyEyebrow(
          canvas,
          from: center + Offset(radius * 0.2, browY - radius * 0.06),
          to: center + Offset(radius * 0.58, browY + radius * 0.02),
          paint: browPaint,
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
          center + Offset(-radius * 0.38, browY + radius * 0.06),
          radius * 0.26,
          math.pi * 0.95,
          math.pi * 0.32,
          browPaint,
        );
        _drawArcBrow(
          canvas,
          center + Offset(radius * 0.38, browY + radius * 0.06),
          radius * 0.26,
          -math.pi * 0.27,
          math.pi * 0.32,
          browPaint,
        );
    }
  }

  void _drawHappyEyebrow(
    Canvas canvas, {
    required Offset from,
    required Offset to,
    required Paint paint,
  }) {
    final mid = Offset((from.dx + to.dx) / 2, (from.dy + to.dy) / 2);
    final control = mid + Offset(0, -paint.strokeWidth * 2.8);
    final path = Path()
      ..moveTo(from.dx, from.dy)
      ..quadraticBezierTo(control.dx, control.dy, to.dx, to.dy);
    canvas.drawPath(path, paint);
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
      ..strokeWidth = radius * 0.085 * highlight
      ..strokeCap = StrokeCap.round;

    final mouthY = center.dy + radius * 0.3;
    final mouthRadius = radius * 0.4;

    switch (mood) {
      case MoodType.happy:
        final smileRect = Rect.fromCenter(
          center: Offset(center.dx, mouthY - mouthRadius * 0.15),
          width: mouthRadius * 2.0,
          height: mouthRadius * 1.15,
        );
        canvas.drawArc(
          smileRect,
          math.pi * 0.08,
          math.pi * 0.84,
          false,
          mouthPaint,
        );
      case MoodType.neutral:
        canvas.drawLine(
          Offset(center.dx - mouthRadius * 0.55, mouthY),
          Offset(center.dx + mouthRadius * 0.55, mouthY),
          mouthPaint,
        );
      case MoodType.sad:
        final frownRect = Rect.fromCenter(
          center: Offset(center.dx, mouthY + mouthRadius * 0.2),
          width: mouthRadius * 1.7,
          height: mouthRadius * 1.0,
        );
        canvas.drawArc(
          frownRect,
          math.pi * 1.08,
          math.pi * 0.76,
          false,
          mouthPaint,
        );

        final tearPaint = Paint()
          ..color = AppColors.sadTear
          ..style = PaintingStyle.fill;
        final tearPath = Path()
          ..moveTo(center.dx + radius * 0.4, center.dy + radius * 0.08)
          ..quadraticBezierTo(
            center.dx + radius * 0.46,
            center.dy + radius * 0.24,
            center.dx + radius * 0.4,
            center.dy + radius * 0.3,
          )
          ..quadraticBezierTo(
            center.dx + radius * 0.34,
            center.dy + radius * 0.24,
            center.dx + radius * 0.4,
            center.dy + radius * 0.08,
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
