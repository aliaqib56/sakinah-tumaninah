import 'package:flutter_test/flutter_test.dart';
import 'package:sakinah_tumaninah/core/app_strings.dart';
import 'package:sakinah_tumaninah/data/adhkar_data.dart';
import 'package:sakinah_tumaninah/data/cities_data.dart';
import 'package:sakinah_tumaninah/data/ruqyah_data.dart';
import 'package:sakinah_tumaninah/data/zikr_data.dart';
import 'package:sakinah_tumaninah/models/spiritual_models.dart';

void _expectCompleteText(LocalizedText t, String context) {
  expect(t.en.trim(), isNotEmpty, reason: '$context EN missing');
  expect(t.ur.trim(), isNotEmpty, reason: '$context UR missing');
  expect(t.ar.trim(), isNotEmpty, reason: '$context AR missing');
}

void main() {
  group('Multilingual spiritual data integrity', () {
    test('Adhkar Morning, Evening, and Peace items are valid and unique', () {
      final all = [
        ...AdhkarData.morning,
        ...AdhkarData.evening,
        ...AdhkarData.peace,
      ];
      expect(AdhkarData.morning.length, greaterThanOrEqualTo(8));
      expect(AdhkarData.evening.length, greaterThanOrEqualTo(8));
      expect(AdhkarData.peace.length, greaterThanOrEqualTo(5));

      final ids = <String>{};
      for (final item in all) {
        expect(ids.add(item.id), isTrue, reason: 'Duplicate id ${item.id}');
        expect(item.arabic.trim(), isNotEmpty);
        expect(item.transliteration.trim(), isNotEmpty);
        expect(item.reference.trim(), isNotEmpty);
        expect(item.target, greaterThan(0));
        _expectCompleteText(item.title, item.id);
        _expectCompleteText(item.meaning, item.id);
      }
    });

    test('All 3 Qaris generate strict HTTPS EveryAyah URLs', () {
      expect(RuqyahData.qaris.length, 3);
      for (final qari in RuqyahData.qaris) {
        _expectCompleteText(qari.name, qari.id);
        final url = qari.ayahUrl(113, 1);
        expect(url, startsWith('https://everyayah.com/data/'));
        expect(url, endsWith('/113001.mp3'));
      }
    });

    test('Ruqyah Evil Eye, Sihr & Tafreeq, and Shifa items are complete', () {
      final all = [
        ...RuqyahData.evilEye,
        ...RuqyahData.sihrTafreeq,
        ...RuqyahData.shifa,
      ];
      expect(RuqyahData.evilEye.length, greaterThanOrEqualTo(6));
      expect(RuqyahData.sihrTafreeq.length, greaterThanOrEqualTo(6));
      expect(RuqyahData.shifa.length, greaterThanOrEqualTo(4));

      final ids = <String>{};
      for (final item in all) {
        expect(ids.add(item.id), isTrue, reason: 'Duplicate ruqyah ${item.id}');
        expect(item.arabic.trim(), isNotEmpty);
        _expectCompleteText(item.title, item.id);
        _expectCompleteText(item.note, item.id);
        if (item.surah != null) {
          expect(item.surah!, inInclusiveRange(1, 114));
          expect(item.ayahs, isNotEmpty);
        }
      }
    });

    test('Zikr presets and Lataif-e-Sitta points are valid', () {
      expect(ZikrData.presets.length, greaterThanOrEqualTo(8));
      for (final p in ZikrData.presets) {
        expect(p.arabic.trim(), isNotEmpty);
        expect(p.transliteration.trim(), isNotEmpty);
        expect(p.defaultTarget, greaterThan(0));
        _expectCompleteText(p.meaning, p.id);
      }

      expect(ZikrData.lataif.length, 6);
      for (final pt in ZikrData.lataif) {
        expect(pt.x, inInclusiveRange(0.0, 1.0));
        expect(pt.y, inInclusiveRange(0.0, 1.0));
        _expectCompleteText(pt.title, pt.id);
        _expectCompleteText(pt.location, pt.id);
        _expectCompleteText(pt.guidance, pt.id);
      }
    });

    test('Cities presets have valid coordinates and AppStrings RTL checks', () {
      expect(CitiesData.presets.length, greaterThanOrEqualTo(20));
      for (final c in CitiesData.presets) {
        expect(c.lat, inInclusiveRange(-90.0, 90.0));
        expect(c.lng, inInclusiveRange(-180.0, 180.0));
      }

      expect(AppStrings.isRtl(AppLang.en), isFalse);
      expect(AppStrings.isRtl(AppLang.ur), isTrue);
      expect(AppStrings.isRtl(AppLang.ar), isTrue);
    });
  });
}
