import 'package:flutter_test/flutter_test.dart';
import 'package:sakinah_tumaninah/core/app_storage.dart';
import 'package:sakinah_tumaninah/core/app_strings.dart';
import 'package:sakinah_tumaninah/models/spiritual_models.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await AppStorage.init();
  });

  group('AppStorage persistence', () {
    test('defaults are calm dark theme, English, Lahore, Hanafi, Alafasy', () {
      expect(AppStorage.isDarkMode, isTrue);
      expect(AppStorage.language, AppLang.en);
      expect(AppStorage.cityName, 'Lahore');
      expect(AppStorage.useHanafi, isTrue);
      expect(AppStorage.selectedQariId, 'alafasy');
    });

    test('persists theme, language, Adhkar counts, and Tasbeeh metrics', () async {
      await AppStorage.setDarkMode(false);
      await AppStorage.setLanguage(AppLang.ur);
      await AppStorage.setAdhkarCount('m_kursi', 1);
      await AppStorage.setTasbeehCount(17);
      await AppStorage.setTasbeehTotal(120);
      await AppStorage.setTasbeehCycles(3);

      expect(AppStorage.isDarkMode, isFalse);
      expect(AppStorage.language, AppLang.ur);
      expect(AppStorage.getAdhkarCount('m_kursi'), 1);
      expect(AppStorage.tasbeehCount, 17);
      expect(AppStorage.tasbeehTotal, 120);
      expect(AppStorage.tasbeehCycles, 3);
    });

    test('persists and restores custom Zikr items cleanly', () async {
      const custom = ZikrPreset(
        id: 'cz_1',
        arabic: 'يَا سَلَامُ',
        transliteration: 'Ya Salam',
        meaning: LocalizedText(
          en: 'Personal Zikr',
          ur: 'ذاتی ذکر',
          ar: 'ذكر شخصي',
        ),
        defaultTarget: 99,
      );
      await AppStorage.saveCustomZikr([custom]);

      final loaded = AppStorage.getCustomZikr();
      expect(loaded.length, 1);
      expect(loaded.first.transliteration, 'Ya Salam');
      expect(loaded.first.arabic, 'يَا سَلَامُ');
      expect(loaded.first.defaultTarget, 99);
    });

    test('persists city coordinates and calculation method', () async {
      await AppStorage.saveLocation(name: 'Makkah', lat: 21.4225, lng: 39.8262);
      await AppStorage.setCalcMethod('umm_al_qura');
      await AppStorage.setUseHanafi(false);

      expect(AppStorage.cityName, 'Makkah');
      expect(AppStorage.latitude, closeTo(21.4225, 0.0001));
      expect(AppStorage.calcMethod, 'umm_al_qura');
      expect(AppStorage.useHanafi, isFalse);
    });
  });
}
