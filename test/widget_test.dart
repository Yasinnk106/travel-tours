import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:travel_and_tours/app/app.dart';

Future<void> signIn(WidgetTester tester) async {
  await tester.enterText(
    find.byKey(const ValueKey('signInEmailField')),
    'alex@travelandtours.com',
  );
  await tester.enterText(
    find.byKey(const ValueKey('signInPasswordField')),
    'travel2026',
  );
  await tester.ensureVisible(find.byKey(const ValueKey('signInSubmitButton')));
  await tester.tap(find.byKey(const ValueKey('signInSubmitButton')));
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 500));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('renders sign-in then enters the travel shell', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: TravelAndToursApp()));
    await tester.pumpAndSettle();

    expect(find.text('Sign in'), findsOneWidget);
    expect(find.text('Enter travel studio'), findsOneWidget);

    await signIn(tester);

    expect(find.text('Travel & Tours'), findsOneWidget);
    expect(find.text('Compose the trip, not the tabs.'), findsOneWidget);
    expect(find.text('AI planner'), findsNothing);
  });

  testWidgets('remains overflow-safe on a compact phone layout', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(375, 812);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const ProviderScope(child: TravelAndToursApp()));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);

    await signIn(tester);
    expect(tester.takeException(), isNull);

    await tester.tap(find.text('Explore'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);

    await tester.tap(find.text('Planner'));
    await tester.pumpAndSettle();
    expect(find.text('AI planner'), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.tap(find.text('Trips'));
    await tester.pumpAndSettle();
    expect(find.text('Active trips'), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    expect(find.text('Profile and ops'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('allows signing out from profile', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: TravelAndToursApp()));
    await tester.pumpAndSettle();

    await signIn(tester);

    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();

    expect(find.byKey(const ValueKey('profileLogoutButton')), findsOneWidget);

    final logoutButton = find.byKey(const ValueKey('profileLogoutButton'));
    await tester.ensureVisible(logoutButton);
    await tester.pumpAndSettle();
    await tester.tap(logoutButton);
    await tester.pumpAndSettle();

    expect(find.text('Sign in'), findsOneWidget);
    expect(find.text('Enter travel studio'), findsOneWidget);
  });

  testWidgets('opens destination detail and launches checkout flow', (
    tester,
  ) async {
    await tester.pumpWidget(const ProviderScope(child: TravelAndToursApp()));
    await tester.pumpAndSettle();

    await signIn(tester);

    final baliTitle = find.text('Bali Coastal Escape');
    await tester.dragUntilVisible(
      baliTitle,
      find.byType(CustomScrollView),
      const Offset(0, -400),
    );
    await tester.pumpAndSettle();

    final baliCard = find
        .ancestor(of: baliTitle, matching: find.byType(InkWell))
        .first;
    await tester.tap(baliCard);
    await tester.pumpAndSettle();

    expect(find.text('Price summary'), findsOneWidget);
    expect(find.text('Available stays'), findsOneWidget);
    expect(find.text('Experience add-ons'), findsOneWidget);

    final bookNowButton = find.byKey(
      const ValueKey('destinationBookNowButton'),
    );
    await tester.ensureVisible(bookNowButton);
    await tester.tap(bookNowButton);
    await tester.pumpAndSettle();

    expect(find.text('Checkout'), findsOneWidget);
    expect(find.text('Contact details and lead preference'), findsOneWidget);
  });
}
