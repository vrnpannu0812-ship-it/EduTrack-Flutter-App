
import 'package:flutter_test/flutter_test.dart';
import 'package:edutrack_app/main.dart';

void main() {
  testWidgets('EduTrack app loads successfully',
      (WidgetTester tester) async {
    await tester.pumpWidget(const EduTrackApp());

    await tester.pumpAndSettle();

    expect(find.text('Welcome, Alex Morgan!'), findsOneWidget);
  });
}
