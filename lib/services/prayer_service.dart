import 'package:adhan/adhan.dart';

class PrayerSchedule {
  final PrayerTimes times;
  final Prayer nextPrayer;
  final DateTime? nextPrayerTime;

  const PrayerSchedule({
    required this.times,
    required this.nextPrayer,
    required this.nextPrayerTime,
  });
}

class PrayerService {
  static const Map<String, String> methodLabels = {
    'karachi': 'Karachi (Hanafi / South Asia)',
    'mwl': 'Muslim World League (Europe / Global)',
    'umm_al_qura': 'Umm al-Qura (Makkah)',
    'isna': 'ISNA (North America)',
    'egypt': 'Egyptian General Authority',
    'dubai': 'Dubai / UAE',
    'turkey': 'Diyanet (Turkey)',
    'singapore': 'Singapore / Malaysia',
  };

  /// Pure offline astronomical calculation — zero network requests, 100% private.
  static PrayerSchedule calculate({
    required double lat,
    required double lng,
    required String methodKey,
    required bool useHanafi,
  }) {
    final coords = Coordinates(lat, lng);
    final params = switch (methodKey) {
      'karachi' => CalculationMethod.karachi.getParameters(),
      'umm_al_qura' => CalculationMethod.umm_al_qura.getParameters(),
      'isna' => CalculationMethod.north_america.getParameters(),
      'egypt' => CalculationMethod.egyptian.getParameters(),
      'dubai' => CalculationMethod.dubai.getParameters(),
      'turkey' => CalculationMethod.turkey.getParameters(),
      'singapore' => CalculationMethod.singapore.getParameters(),
      _ => CalculationMethod.muslim_world_league.getParameters(),
    };
    params.madhab = useHanafi ? Madhab.hanafi : Madhab.shafi;

    final now = DateTime.now();
    final today = DateComponents.from(now);
    final times = PrayerTimes(coords, today, params);

    var next = times.nextPrayer();
    DateTime? nextTime = times.timeForPrayer(next);
    if (next == Prayer.none || nextTime == null) {
      final tomorrow = DateComponents.from(now.add(const Duration(days: 1)));
      final tomorrowTimes = PrayerTimes(coords, tomorrow, params);
      next = Prayer.fajr;
      nextTime = tomorrowTimes.fajr;
    }

    return PrayerSchedule(
      times: times,
      nextPrayer: next,
      nextPrayerTime: nextTime,
    );
  }
}
