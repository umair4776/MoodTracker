import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mood_tracker_assessment/cubit/mood_tracker_cubit.dart';
import 'package:mood_tracker_assessment/cubit/mood_tracker_state.dart';
import 'package:mood_tracker_assessment/models/mood_type.dart';
import 'package:mood_tracker_assessment/painters/mood_face_painter.dart';
import 'package:mood_tracker_assessment/widgets/mood_face.dart';

void main() {
  test('MoodFacePainter shouldRepaint when mood changes', () {
    final happy = MoodFacePainter(mood: MoodType.happy);
    final sad = MoodFacePainter(mood: MoodType.sad);

    expect(happy.shouldRepaint(sad), isTrue);
    expect(happy.shouldRepaint(happy), isFalse);
  });

  blocTest<MoodTrackerCubit, MoodTrackerState>(
    'MoodTrackerCubit keeps only seven entries',
    build: MoodTrackerCubit.new,
    act: (cubit) {
      for (var i = 0; i < 10; i++) {
        cubit.logMood(MoodType.neutral);
      }
    },
    verify: (cubit) {
      expect(cubit.state.entries.length, MoodTrackerState.maxEntries);
    },
  );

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
