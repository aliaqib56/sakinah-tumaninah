import 'package:adhan/adhan.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:intl/intl.dart' hide TextDirection;
import '../core/app_storage.dart';
import '../core/app_strings.dart';
import '../core/app_theme.dart';
import '../data/cities_data.dart';
import '../services/prayer_service.dart';

class PrayerScreen extends StatefulWidget {
  final AppLang lang;
  const PrayerScreen({super.key, required this.lang});

  @override
  State<PrayerScreen> createState() => _PrayerScreenState();
}

class _PrayerScreenState extends State<PrayerScreen> {
  String _city = AppStorage.cityName;
  double _lat = AppStorage.latitude;
  double _lng = AppStorage.longitude;
  String _method = AppStorage.calcMethod;
  bool _hanafi = AppStorage.useHanafi;
  bool _locating = false;

  Future<void> _useCurrentRegion() async {
    setState(() => _locating = true);
    try {
      final enabled = await Geolocator.isLocationServiceEnabled();
      if (!enabled) {
        _toast(
          AppStrings.pick(
            widget.lang,
            en: 'Please enable Location, or pick a city below.',
            ur: 'براہِ کرم لوکیشن آن کریں یا نیچے سے شہر منتخب کریں۔',
            ar: 'يرجى تفعيل الموقع أو اختيار مدينة من القائمة.',
          ),
        );
        return;
      }
      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        _toast(
          AppStrings.pick(
            widget.lang,
            en: 'Location denied — offline city selector works anytime.',
            ur: 'لوکیشن کی اجازت نہیں ملی — آپ شہر کی فہرست استعمال کر سکتے ہیں۔',
            ar: 'تم رفض الموقع — يمكنك اختيار المدينة بدون إنترنت.',
          ),
        );
        return;
      }
      final pos = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.low,
        ),
      );
      await AppStorage.saveLocation(
        name: 'GPS Region',
        lat: pos.latitude,
        lng: pos.longitude,
      );
      if (!mounted) return;
      setState(() {
        _city = 'GPS Region';
        _lat = pos.latitude;
        _lng = pos.longitude;
      });
      _toast(
        AppStrings.pick(
          widget.lang,
          en: 'Updated offline prayer timings for your region.',
          ur: 'آپ کے علاقے کے مطابق اوقاتِ نماز اپڈیٹ ہو گئے۔',
          ar: 'تم تحديث مواقيت الصلاة لمنطقتك بدون إنترنت.',
        ),
      );
    } catch (_) {
      _toast(
        AppStrings.pick(
          widget.lang,
          en: 'Could not read GPS — choose a city manually.',
          ur: 'GPS دستیاب نہیں — نیچے سے شہر منتخب کریں۔',
          ar: 'تعذر تحديد الموقع — اختر مدينة يدوياً.',
        ),
      );
    } finally {
      if (mounted) setState(() => _locating = false);
    }
  }

  void _toast(String msg) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  @override
  Widget build(BuildContext context) {
    final l = widget.lang;
    final accent = AppTheme.accent(context);
    final muted = AppTheme.mutedText(context);
    final schedule = PrayerService.calculate(
      lat: _lat,
      lng: _lng,
      methodKey: _method,
      useHanafi: _hanafi,
    );
    final fmt = DateFormat.jm();
    final rows = [
      (
        Prayer.fajr,
        AppStrings.pick(l, en: 'Fajr', ur: 'فجر', ar: 'الفجر'),
        schedule.times.fajr,
      ),
      (
        Prayer.sunrise,
        AppStrings.pick(l, en: 'Sunrise', ur: 'طلوعِ آفتاب', ar: 'الشروق'),
        schedule.times.sunrise,
      ),
      (
        Prayer.dhuhr,
        AppStrings.pick(l, en: 'Dhuhr', ur: 'ظہر', ar: 'الظهر'),
        schedule.times.dhuhr,
      ),
      (
        Prayer.asr,
        AppStrings.pick(l, en: 'Asr', ur: 'عصر', ar: 'العصر'),
        schedule.times.asr,
      ),
      (
        Prayer.maghrib,
        AppStrings.pick(l, en: 'Maghrib', ur: 'مغرب', ar: 'المغرب'),
        schedule.times.maghrib,
      ),
      (
        Prayer.isha,
        AppStrings.pick(l, en: 'Isha', ur: 'عشاء', ar: 'العشاء'),
        schedule.times.isha,
      ),
    ];

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      children: [
        Text(
          AppStrings.pick(
            l,
            en: 'Calculated 100% offline on your phone — coordinates never leave your device.',
            ur: '100% آف لائن حساب — آپ کا مقام کہیں نہیں بھیجا جاتا۔',
            ar: 'تُحسب محلياً بالكامل بدون إنترنت لحماية خصوصيتك.',
          ),
          style: TextStyle(fontSize: 12, color: muted),
        ),
        const SizedBox(height: 12),

        // Compact Header Bar (City + GPS)
        Card(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            child: Row(
              children: [
                Icon(Icons.location_on_outlined, color: accent, size: 20),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    '$_city (${_lat.toStringAsFixed(2)}, ${_lng.toStringAsFixed(2)})',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
                const SizedBox(width: 8),
                FilledButton.tonalIcon(
                  onPressed: _locating ? null : _useCurrentRegion,
                  icon: _locating
                      ? const SizedBox(
                          width: 14,
                          height: 14,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.my_location_rounded, size: 16),
                  label: Text(
                    AppStrings.pick(l, en: 'GPS', ur: 'مقام', ar: 'موقعي'),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 10),

        // Prayer Times Schedule immediately visible at the top
        ...rows.map((r) {
          final isNext = r.$1 == schedule.nextPrayer;
          return Card(
            color: isNext ? accent.withValues(alpha: 0.16) : null,
            child: ListTile(
              dense: true,
              title: Text(
                r.$2,
                style: TextStyle(
                  fontWeight: isNext ? FontWeight.w700 : FontWeight.w500,
                  color: isNext ? accent : null,
                ),
              ),
              trailing: Text(
                fmt.format(r.$3),
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: isNext ? FontWeight.w700 : FontWeight.w500,
                  color: isNext ? accent : null,
                ),
              ),
            ),
          );
        }),
        const SizedBox(height: 12),

        // Region & Calculation Settings Card
        Card(
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DropdownButtonFormField<String>(
                  key: ValueKey('city_$_city'),
                  initialValue: CitiesData.presets.any((c) => c.name == _city)
                      ? _city
                      : null,
                  isExpanded: true,
                  decoration: InputDecoration(
                    labelText: AppStrings.pick(
                      l,
                      en: 'Or pick a city offline',
                      ur: 'یا شہر منتخب کریں',
                      ar: 'أو اختر مدينة',
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 10,
                    ),
                  ),
                  items: CitiesData.presets
                      .map(
                        (c) => DropdownMenuItem(
                          value: c.name,
                          child: Text(
                            '${c.name}, ${c.country}',
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      )
                      .toList(),
                  onChanged: (name) async {
                    if (name == null) return;
                    final city =
                        CitiesData.presets.firstWhere((c) => c.name == name);
                    await AppStorage.saveLocation(
                      name: city.name,
                      lat: city.lat,
                      lng: city.lng,
                    );
                    await AppStorage.setCalcMethod(city.defaultMethod);
                    if (!mounted) return;
                    setState(() {
                      _city = city.name;
                      _lat = city.lat;
                      _lng = city.lng;
                      _method = city.defaultMethod;
                    });
                  },
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<String>(
                  key: ValueKey('method_$_method'),
                  initialValue: _method,
                  isExpanded: true,
                  decoration: InputDecoration(
                    labelText: AppStrings.pick(
                      l,
                      en: 'Calculation Method',
                      ur: 'طریقۂ حساب',
                      ar: 'طريقة الحساب',
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 10,
                    ),
                  ),
                  items: PrayerService.methodLabels.entries
                      .map(
                        (e) => DropdownMenuItem(
                          value: e.key,
                          child: Text(
                            e.value,
                            style: const TextStyle(fontSize: 13),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      )
                      .toList(),
                  onChanged: (m) async {
                    if (m == null) return;
                    await AppStorage.setCalcMethod(m);
                    if (mounted) setState(() => _method = m);
                  },
                ),
                const SizedBox(height: 6),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(
                    AppStrings.pick(
                      l,
                      en: 'Hanafi Asr Timing',
                      ur: 'حنفی وقتِ عصر',
                      ar: 'وقت العصر (المذهب الحنفي)',
                    ),
                    style: const TextStyle(fontSize: 14),
                  ),
                  subtitle: Text(
                    _hanafi
                        ? 'Hanafi (standard Ahlus-Sunnah)'
                        : 'Shafi’i / Maliki / Hanbali',
                    style: TextStyle(fontSize: 12, color: muted),
                  ),
                  value: _hanafi,
                  onChanged: (v) async {
                    await AppStorage.setUseHanafi(v);
                    if (mounted) setState(() => _hanafi = v);
                  },
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
