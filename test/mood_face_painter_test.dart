import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mood_tracker_assessment/models/mood_type.dart';
import 'package:mood_tracker_assessment/painters/mood_face_painter.dart';
import 'package:mood_tracker_assessment/providers/mood_tracker_provider.dart';
import 'package:mood_tracker_assessment/widgets/mood_face.dart';

void main() {
  test('MoodFacePainter shouldRepaint when mood changes', () {
    final happy = MoodFacePainter(mood: MoodType.happy);
    final sad = MoodFacePainter(mood: MoodType.sad);

    expect(happy.shouldRepaint(sad), isTrue);
    expect(happy.shouldRepaint(happy), isFalse);
  });

  test('MoodTrackerProvider keeps only seven entries', () {
    final provider = MoodTrackerProvider();

    for (var i = 0; i < 10; i++) {
      provider.logMood(MoodType.neutral);
    }

    expect(provider.entries.length, MoodTrackerProvider.maxEntries);
  });

  testWidgets('MoodFace renders without exceptions', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: MoodFace(mood: MoodType.happy, size: 48),
        ),
      ),
    );

    expect(find.byType(MoodFace), findsOneWidget);
  });
}
