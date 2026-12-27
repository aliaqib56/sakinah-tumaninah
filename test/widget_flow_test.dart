import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sakinah_tumaninah/core/app_storage.dart';
import 'package:sakinah_tumaninah/main.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await AppStorage.init();
  });

  Future<void> pumpApp(WidgetTester tester) async {
    // Test on a narrow 360x640 Android viewport to catch any overflow issues
    tester.view.physicalSize = const Size(360, 640);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(const SakinahApp());
    await tester.pump(const Duration(milliseconds: 200));
  }

  Future<void> tapSafe(WidgetTester tester, Finder finder) async {
    await tester.ensureVisible(finder);
    await tester.pump(const Duration(milliseconds: 100));
    await tester.tap(finder);
    await tester.pump(const Duration(milliseconds: 200));
  }

  testWidgets('Full UI/UX flow across all screens, languages, and themes',
      (tester) async {
    await pumpApp(tester);

    // 1. Home Sanctuary renders cleanly
    expect(find.text("Sakinah Tuma'ninah"), findsOneWidget);
    expect(find.text('Your quiet sanctuary'), findsOneWidget);

    // Test Mood Check-in card and direct CTA navigation
    await tapSafe(tester, find.text('Heavy / Sad'));
    expect(find.text('Open Peace & Relief'), findsOneWidget);
    await tapSafe(tester, find.text('Open Peace & Relief'));
    expect(find.text('Relief from Anxiety & Depression'), findsOneWidget);

    // Switch Adhkar to Morning and tap Ayatul Kursi counter -> Done
    await tapSafe(tester, find.text('Morning'));
    await tapSafe(tester, find.text('0 / 1').first);
    expect(find.text('✓ Done'), findsWidgets);

    // 2. Ruqyah Tab: test categories & all 3 Qaris
    await tapSafe(tester, find.text('Ruqyah'));
    expect(find.text('Mishary Alafasy'), findsOneWidget);
    expect(find.text('Maher Al-Muaiqly'), findsOneWidget);
    expect(find.text('Saad Al-Ghamdi'), findsOneWidget);

    await tapSafe(tester, find.text('Sihr & Tafreeq'));
    expect(find.text('Allah Will Undo Sihr'), findsOneWidget);

    await tapSafe(tester, find.text('Shifa & Sakina'));
    expect(find.text('Ayat-us-Sakina (Tranquility)'), findsOneWidget);

    await tapSafe(tester, find.text('Sunnah Guide'));
    expect(find.textContaining('Begin with firm trust'), findsOneWidget);

    // 3. Tasbeeh Tab: tap circle, verify count & undo
    await tapSafe(tester, find.text('Tasbeeh'));
    await tapSafe(tester, find.byKey(const Key('tasbeeh_tap_circle')));
    expect(find.text('1'), findsWidgets);

    await tapSafe(tester, find.text('−1'));
    expect(find.text('0'), findsWidgets);

    // 4. Qalbi Tab: timer, Lataif map tap, Adab sheet
    await tapSafe(tester, find.text('Qalbi'));
    expect(find.text('Zikr-e-Qalbi Sanctuary'), findsOneWidget);

    await tapSafe(tester, find.text('Begin Silence'));
    await tester.pump(const Duration(seconds: 2));
    expect(find.text('Pause'), findsOneWidget);
    await tapSafe(tester, find.text('Pause'));

    await tapSafe(tester, find.byKey(const Key('latifah_rooh')));
    expect(find.textContaining('Rooh (Spirit)'), findsOneWidget);

    // 5. Cycle Languages (EN -> Urdu RTL -> Arabic RTL -> EN LTR) and toggle Light Mode
    await tapSafe(tester, find.text('EN'));
    expect(find.text('اردو'), findsOneWidget);

    await tapSafe(tester, find.text('اردو'));
    expect(find.text('عربي'), findsOneWidget);

    await tapSafe(tester, find.text('عربي'));
    expect(find.text('EN'), findsOneWidget);

    // Toggle Fajr Light Theme
    await tapSafe(tester, find.byTooltip('Switch theme'));

    // 6. Open Regional Namaz Timings screen from AppBar mosque icon
    await tapSafe(tester, find.byTooltip('Namaz'));
    await tester.pump(const Duration(milliseconds: 250));
    expect(find.text('Regional Namaz Timings'), findsOneWidget);
    expect(find.text('Fajr'), findsOneWidget);
    expect(find.text('Maghrib'), findsOneWidget);
    await tester.ensureVisible(find.text('Isha'));
    expect(find.text('Isha'), findsOneWidget);

    expect(tester.takeException(), isNull);
  });
}
