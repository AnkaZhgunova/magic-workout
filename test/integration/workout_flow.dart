import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:magic_workout/main.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('Workout Flow', () {
    testWidgets('Add and edit a workout', (tester) async {
      // Start the app
      await tester.pumpWidget(MagicWorkout());

      // Verify initial screen (assuming it shows empty state)
      expect(find.text('No workouts recorded yet...'), findsOneWidget);

      // Tap the FAB to add a new workout
      await tester.tap(find.byType(FloatingActionButton));
      await tester.pumpAndSettle();

      // Verify we're on the edit screen
      expect(find.text('Edit workout'), findsOneWidget);

      // Find and tap the "Add Set" button
      await tester.tap(find.text('Add Set'));
      await tester.pump();

      // Verify the set was added (assuming it shows default values)
      expect(find.text('Bench Press'), findsOneWidget);

      // Tap back button to save
      await tester.tap(find.byIcon(Icons.arrow_back));
      await tester.pumpAndSettle();

      // Verify we're back on the list screen with the new workout
      expect(find.text('Workout #1'), findsOneWidget);
    });
  });
}