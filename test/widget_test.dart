import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:bituon_mobprog/constants.dart';
import 'package:bituon_mobprog/main.dart';

Future<void> openApp(WidgetTester tester, {Size size = const Size(412, 915)}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  await tester.pumpWidget(const MainApp());
  await tester.pumpAndSettle();
}

Future<void> tapVisible(WidgetTester tester, Finder finder) async {
  await tester.ensureVisible(finder);
  await tester.pumpAndSettle();
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('Opens the profile with the title and local photos', (tester) async {
    await openApp(tester);
    expect(tester.widget<BottomNavigationBar>(find.byType(BottomNavigationBar))
        .currentIndex, 2);
    expect(find.descendant(of: find.byType(AppBar), matching: find.text(profileName)),
        findsOneWidget);
    expect(find.text('Posts'), findsOneWidget);
    expect(find.text('About'), findsOneWidget);
    expect(find.text('Photos'), findsOneWidget);
    expect(find.image(const AssetImage(coverImagePath)), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Follow and navigation preserve the profile state', (tester) async {
    await openApp(tester);
    await tapVisible(tester, find.text('Follow'));
    expect(find.text('Following'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.home));
    await tester.pumpAndSettle();
    expect(find.text('News Feed'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.notifications));
    await tester.pumpAndSettle();
    expect(find.descendant(
      of: find.byType(AppBar),
      matching: find.text('Notifications'),
    ), findsOneWidget);
    await tester.tap(find.descendant(
      of: find.byType(BottomNavigationBar),
      matching: find.byIcon(Icons.person),
    ));
    await tester.pumpAndSettle();
    expect(find.text('Following'), findsOneWidget);
    await tapVisible(tester, find.text('Following'));
    expect(find.text('Follow'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Likes and comments survive profile tab changes', (tester) async {
    await openApp(tester);
    await tapVisible(tester, find.text('Like'));
    expect(find.text('Liked'), findsOneWidget);
    expect(find.text('121'), findsOneWidget);
    await tapVisible(tester, find.text('Liked'));
    expect(find.text('120'), findsOneWidget);
    await tester.ensureVisible(find.byType(TextField));
    await tester.enterText(find.byType(TextField), 'My local comment');
    await tapVisible(tester, find.byTooltip('Post comment'));
    expect(find.textContaining('My local comment', findRichText: true), findsOneWidget);
    await tapVisible(tester, find.text('About'));
    expect(find.text('National University'), findsOneWidget);
    await tapVisible(tester, find.text('Posts'));
    expect(find.textContaining('My local comment', findRichText: true), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Photos opens local images and Message explains demo scope', (tester) async {
    final semantics = tester.ensureSemantics();
    addTearDown(semantics.dispose);
    await openApp(tester);
    await tapVisible(tester, find.text('Photos'));
    await tapVisible(tester, find.bySemanticsLabel('Profile photo'));
    expect(find.byType(Dialog), findsOneWidget);
    await tester.tap(find.text('Close'));
    await tester.pumpAndSettle();
    await tapVisible(tester, find.text('Message'));
    expect(find.byType(AlertDialog), findsOneWidget);
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });

  testWidgets('Small screens and large text can scroll without overflow', (tester) async {
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await openApp(tester, size: const Size(320, 568));
    await tapVisible(tester, find.text('View comments'));
    expect(find.text('No comments yet.'), findsOneWidget);
    await tapVisible(tester, find.text('About'));
    expect(find.text('National University'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
