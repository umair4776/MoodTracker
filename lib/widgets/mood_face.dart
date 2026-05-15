import 'package:flutter/material.dart';

import '../models/mood_type.dart';
import '../painters/mood_face_painter.dart';

class MoodFace extends StatelessWidget {
  const MoodFace({
    super.key,
    required this.mood,
    this.size = 72,
    this.highlight = 1,
    this.faceColor,
    this.featureColor,
  });

  final MoodType mood;
  final double size;
  final double highlight;
  final Color? faceColor;
  final Color? featureColor;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: MoodFacePainter(
          mood: mood,
          highlight: highlight,
          faceColor: faceColor ?? const Color(0xFFFFE082),
          featureColor: featureColor ?? const Color(0xFF37474F),
        ),
      ),
    );
  }
}
