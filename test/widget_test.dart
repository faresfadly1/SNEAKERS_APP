import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:sneakers_app/data/dummy_data.dart';
import 'package:sneakers_app/main.dart';
import 'package:sneakers_app/utils/app_methods.dart';
import 'package:sneakers_app/view/bag/bag_screen.dart';
import 'package:sneakers_app/view/detail/detail_screen.dart';
import 'package:sneakers_app/view/home/home_screen.dart';
import 'package:sneakers_app/view/profile/profile_screen.dart';

const added = 'Successfully Added to your bag!';
const alreadyAdded = 'You have added this item before!';

/// The fade-in animations start one after the other with timers.
Future<void> waitForFades(WidgetTester tester) async {
  for (var i = 0; i < 40; i++) {
    await tester.pump(const Duration(milliseconds: 200));
  }
}

/// Starts the app on a phone-sized screen and lets the fade-in animations end.
Future<void> openApp(WidgetTester tester) async {
  tester.view.physicalSize = const Size(430, 932);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(const MyApp());
  await waitForFades(tester);
}

Future<void> openTab(WidgetTester tester, IconData icon) async {
  await tester.tap(find.byIcon(icon));
  await waitForFades(tester);
}

/// Opens the first shoe of the large list on the home screen.
Future<void> openFirstShoe(WidgetTester tester) async {
  await tester.tap(find.text(availableShoes.first.model).first);
  await waitForFades(tester);
}

Future<void> tapAddToBag(WidgetTester tester) async {
  final button = find.text('ADD TO BAG');
  await tester.ensureVisible(button);
  await waitForFades(tester);
  await tester.tap(button);
  await tester.pump();
  await tester.pump(const Duration(seconds: 1));
}

/// Tests normally draw every letter as a wide square. The app's own fonts give
/// the same layout as on a phone.
Future<void> loadFonts() async {
  for (final family in ['Quicksand', 'OpenSans']) {
    final loader = FontLoader(family)
      ..addFont(rootBundle.load('assets/fonts/$family-Regular.ttf'))
      ..addFont(rootBundle.load('assets/fonts/$family-Bold.ttf'));
    await loader.load();
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(loadFonts);

  // The bag is one shared list, so every test starts and ends with an empty one.
  setUp(itemsOnBag.clear);
  tearDown(itemsOnBag.clear);

  test('the total is the sum of the prices in the bag', () {
    expect(AppMethods.sumOfItemsOnBag(), 0);
    itemsOnBag.addAll([availableShoes[0], availableShoes[1]]);
    expect(AppMethods.sumOfItemsOnBag(), 320);
  });

  testWidgets('starts on the home screen with the first shoe', (tester) async {
    await openApp(tester);
    expect(find.byType(HomeScreen), findsOneWidget);
    expect(find.text('Discover'), findsOneWidget);
    expect(find.text('AIR-MAX'), findsWidgets);
    expect(find.text(r'$130.00'), findsWidgets);
  });

  testWidgets('the navigation bar opens the bag, the profile and home',
      (tester) async {
    // The profile photo comes from the internet, which tests cannot reach.
    final report = FlutterError.onError;
    FlutterError.onError = (details) {
      if (details.exception is! NetworkImageLoadException) {
        report?.call(details);
      }
    };
    await openApp(tester);
    await openTab(tester, CupertinoIcons.shopping_cart);
    expect(find.byType(MyBagScreen), findsOneWidget);
    await openTab(tester, CupertinoIcons.person);
    expect(find.byType(Profile), findsOneWidget);
    expect(find.text('My Status'), findsOneWidget);
    await openTab(tester, CupertinoIcons.home);
    FlutterError.onError = report;
    expect(find.byType(HomeScreen), findsOneWidget);
  });

  testWidgets('an empty bag says that no shoes were added', (tester) async {
    await openApp(tester);
    await openTab(tester, CupertinoIcons.shopping_cart);
    expect(find.text('No shoes added!'), findsOneWidget);
    expect(find.text('Total 0 Items'), findsOneWidget);
  });

  testWidgets('a shoe opens its own page and the arrow goes back',
      (tester) async {
    await openApp(tester);
    await openFirstShoe(tester);
    final page = tester.widget<DetailScreen>(find.byType(DetailScreen));
    expect(page.model, same(availableShoes.first));
    expect(find.text(r'$130.00'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.arrow_back));
    await waitForFades(tester);
    expect(find.byType(DetailScreen), findsNothing);
    expect(find.byType(HomeScreen), findsOneWidget);
  });

  testWidgets('a shoe can be added once and is refused the second time',
      (tester) async {
    await openApp(tester);
    await openFirstShoe(tester);
    await tapAddToBag(tester);
    expect(find.text(added), findsOneWidget);
    expect(itemsOnBag, [availableShoes.first]);
    await tapAddToBag(tester);
    expect(find.text(alreadyAdded), findsOneWidget);
    expect(itemsOnBag, hasLength(1));
  });

  testWidgets('the bag shows added shoes and updates when one is removed',
      (tester) async {
    itemsOnBag.addAll([availableShoes[0], availableShoes[1]]);
    await openApp(tester);
    await openTab(tester, CupertinoIcons.shopping_cart);
    expect(find.text('Total 2 Items'), findsOneWidget);
    expect(find.text(r'$320.0'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.remove).first);
    await waitForFades(tester);
    expect(itemsOnBag, [availableShoes[1]]);
    expect(find.text('Total 1 Items'), findsOneWidget);
    expect(find.text('AIR-MAX'), findsNothing);
    // The row and the total both show the price of the shoe that is left.
    expect(find.text(r'$190.0'), findsNWidgets(2));
  });

  testWidgets('a tapped shoe size is highlighted', (tester) async {
    await openApp(tester);
    await openFirstShoe(tester);
    final size = find.text('7.5');
    await tester.ensureVisible(size);
    await waitForFades(tester);
    final before = tester.widget<Text>(size).style?.color;
    await tester.tap(size);
    await waitForFades(tester);
    expect(tester.widget<Text>(size).style?.color, isNot(before));
  });
}
