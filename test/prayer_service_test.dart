import 'package:adhan/adhan.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sakinah_tumaninah/data/cities_data.dart';
import 'package:sakinah_tumaninah/services/prayer_service.dart';

void main() {
  group('PrayerService offline astronomical calculations', () {
    test('calculates ordered daily prayer times for Lahore', () {
      final schedule = PrayerService.calculate(
        lat: 31.5204,
        lng: 74.3587,
        methodKey: 'karachi',
        useHanafi: true,
      );

      final t = schedule.times;
      expect(t.fajr.isBefore(t.sunrise), isTrue);
      expect(t.sunrise.isBefore(t.dhuhr), isTrue);
      expect(t.dhuhr.isBefore(t.asr), isTrue);
      expect(t.asr.isBefore(t.maghrib), isTrue);
      expect(t.maghrib.isBefore(t.isha), isTrue);
      expect(schedule.nextPrayerTime, isNotNull);
    });

    test('Hanafi Asr is strictly later than Shafi Asr', () {
      final hanafi = PrayerService.calculate(
        lat: 31.5204,
        lng: 74.3587,
        methodKey: 'karachi',
        useHanafi: true,
      );
      final shafi = PrayerService.calculate(
        lat: 31.5204,
        lng: 74.3587,
        methodKey: 'karachi',
        useHanafi: false,
      );

      expect(hanafi.times.asr.isAfter(shafi.times.asr), isTrue);
    });

    test('supports all calculation methods and all preset cities offline', () {
      for (final city in CitiesData.presets) {
        final schedule = PrayerService.calculate(
          lat: city.lat,
          lng: city.lng,
          methodKey: city.defaultMethod,
          useHanafi: true,
        );
        expect(schedule.nextPrayer, isNot(Prayer.none));
        expect(schedule.nextPrayerTime, isNotNull);
      }

      for (final method in PrayerService.methodLabels.keys) {
        final schedule = PrayerService.calculate(
          lat: 21.4225,
          lng: 39.8262,
          methodKey: method,
          useHanafi: true,
        );
        expect(schedule.times.fajr, isA<DateTime>());
      }
    });
  });
}
