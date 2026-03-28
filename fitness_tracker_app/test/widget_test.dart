import 'package:flutter_test/flutter_test.dart';
import 'package:fitness_tracker_app/main.dart';

void main() {
  testWidgets('Dashboard smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const FitnessTrackerApp());

    // Verify that our app name exists.
    expect(find.text('Fitness Pro'), findsOneWidget);
  });
}
