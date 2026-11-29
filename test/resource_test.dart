import 'package:campus_companion_connected_student_hub/resource.dart';
import 'package:campus_companion_connected_student_hub/resource_detail_screen.dart';
import 'package:campus_companion_connected_student_hub/resource_list.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  test('campusResources contains at least 3 expected resources', () {
    expect(campusResources.length, greaterThanOrEqualTo(3));

    final titles = campusResources.map((r) => r.title).toList();
    expect(titles, containsAll(['Library', 'Computer Laboratory', 'Student Services']));
  });

  testWidgets('tapping each resource opens ResourceDetailScreen with its own data', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: ResourceListScreen(),
      ),
    );

    // Verify list items render.
    expect(find.text('Library'), findsOneWidget);
    expect(find.text('Computer Laboratory'), findsOneWidget);
    expect(find.text('Student Services'), findsOneWidget);

    // Tap the first item (Library) and verify its details.
    final library = campusResources[0];
    await tester.tap(find.text(library.title));
    await tester.pumpAndSettle();

    expect(find.byType(ResourceDetailScreen), findsOneWidget);
    expect(find.text(library.id), findsOneWidget);
    expect(find.text(library.title), findsWidgets);
    expect(find.text(library.description), findsOneWidget);
    expect(find.text('${library.rating.toStringAsFixed(1)} / 5.0'), findsWidgets);

    // Go back and tap the second item (Computer Laboratory) to verify distinct data.
    await tester.pageBack();
    await tester.pumpAndSettle();

    final computerLab = campusResources[1];
    await tester.tap(find.text(computerLab.title));
    await tester.pumpAndSettle();

    expect(find.byType(ResourceDetailScreen), findsOneWidget);
    expect(find.text(computerLab.id), findsOneWidget);
    expect(find.text(computerLab.description), findsOneWidget);
    expect(find.text(library.id), findsNothing);
  });
}
