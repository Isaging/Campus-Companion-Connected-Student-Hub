import 'package:campus_companion_connected_student_hub/about_screen.dart';
import 'package:campus_companion_connected_student_hub/community_profile_card.dart';
import 'package:campus_companion_connected_student_hub/home_screen.dart';
import 'package:campus_companion_connected_student_hub/main.dart';
import 'package:campus_companion_connected_student_hub/profile_screen.dart';
import 'package:campus_companion_connected_student_hub/resource_detail_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('Home embeds campus resources and opens resource details', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const CampusCompanionApp());

    expect(find.byType(HomeScreen), findsOneWidget);
    expect(find.text('Library'), findsOneWidget);
    expect(find.text('Computer Laboratory'), findsOneWidget);
    expect(find.text('Student Services'), findsOneWidget);

    await tester.tap(find.text('Library'));
    await tester.pumpAndSettle();

    expect(find.byType(ResourceDetailScreen), findsOneWidget);
    expect(find.text('RES-001'), findsOneWidget);
  });

  testWidgets('Home pushes Profile and AppBar back arrow pops back to Home', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const CampusCompanionApp());

    await tester.tap(find.text('Community Profile'));
    await tester.pumpAndSettle();

    expect(find.byType(ProfileScreen), findsOneWidget);
    expect(find.byType(CommunityProfileCard), findsOneWidget);

    // Profile is pushed onto Home, so the AppBar back arrow pops back cleanly.
    await tester.pageBack();
    await tester.pumpAndSettle();

    expect(find.byType(HomeScreen), findsOneWidget);
    expect(find.byType(ProfileScreen), findsNothing);
  });

  testWidgets('Drawer navigates between Home and About without stacking', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const CampusCompanionApp());

    // Open Drawer on Home and navigate to About.
    await tester.tap(find.byTooltip('Open navigation menu'));
    await tester.pumpAndSettle();

    expect(find.text('Home'), findsOneWidget);
    expect(find.text('About'), findsOneWidget);

    await tester.tap(find.text('About'));
    await tester.pumpAndSettle();

    expect(find.byType(AboutScreen), findsOneWidget);
    expect(find.byType(HomeScreen), findsNothing);

    // Confirm the stack was replaced (no back route beneath About).
    final navigatorState = tester.state<NavigatorState>(find.byType(Navigator));
    expect(navigatorState.canPop(), isFalse);

    // Open Drawer on About and return to Home without stacking.
    await tester.tap(find.byTooltip('Open navigation menu'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Home'));
    await tester.pumpAndSettle();

    expect(find.byType(HomeScreen), findsOneWidget);
    expect(find.byType(AboutScreen), findsNothing);
    expect(navigatorState.canPop(), isFalse);
  });

  testWidgets('About Go Home button returns to Home without stacking', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const CampusCompanionApp());

    await tester.tap(find.byTooltip('Open navigation menu'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('About'));
    await tester.pumpAndSettle();

    expect(find.byType(AboutScreen), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Go Home'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Go Home'));
    await tester.pumpAndSettle();

    expect(find.byType(HomeScreen), findsOneWidget);
    final navigatorState = tester.state<NavigatorState>(find.byType(Navigator));
    expect(navigatorState.canPop(), isFalse);
  });
}
