import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/spiritual_models.dart';
import 'app_strings.dart';

class AppStorage {
  static SharedPreferences? _prefs;

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  static void initWith(SharedPreferences prefs) {
    _prefs = prefs;
  }

  static SharedPreferences get _store {
    final p = _prefs;
    if (p == null) {
      throw StateError('AppStorage.init() must be called before access.');
    }
    return p;
  }

  static bool get isDarkMode => _store.getBool('is_dark') ?? true;
  static Future<void> setDarkMode(bool v) => _store.setBool('is_dark', v);

  static AppLang get language {
    final code = _store.getString('lang') ?? 'en';
    return AppLang.values.firstWhere(
      (e) => e.name == code,
      orElse: () => AppLang.en,
    );
  }

  static Future<void> setLanguage(AppLang lang) =>
      _store.setString('lang', lang.name);

  static int getAdhkarCount(String id) => _store.getInt('adhkar_$id') ?? 0;
  static Future<void> setAdhkarCount(String id, int v) =>
      _store.setInt('adhkar_$id', v);

  static bool get showTranslit => _store.getBool('show_translit') ?? true;
  static Future<void> setShowTranslit(bool v) =>
      _store.setBool('show_translit', v);

  static int get tasbeehIndex => _store.getInt('tb_index') ?? 0;
  static Future<void> setTasbeehIndex(int v) => _store.setInt('tb_index', v);

  static int get tasbeehCount => _store.getInt('tb_count') ?? 0;
  static Future<void> setTasbeehCount(int v) => _store.setInt('tb_count', v);

  static int get tasbeehTarget => _store.getInt('tb_target') ?? 33;
  static Future<void> setTasbeehTarget(int v) => _store.setInt('tb_target', v);

  static int get tasbeehTotal => _store.getInt('tb_total') ?? 0;
  static Future<void> setTasbeehTotal(int v) => _store.setInt('tb_total', v);

  static int get tasbeehCycles => _store.getInt('tb_cycles') ?? 0;
  static Future<void> setTasbeehCycles(int v) => _store.setInt('tb_cycles', v);

  static List<ZikrPreset> getCustomZikr() {
    final raw = _store.getString('custom_zikr_v1');
    if (raw == null || raw.isEmpty) return [];
    try {
      final decoded = jsonDecode(raw) as List<dynamic>;
      return decoded.map((item) {
        final m = item as Map<String, dynamic>;
        final title = (m['title'] as String? ?? '').trim();
        final arabic = (m['arabic'] as String? ?? title).trim();
        final target = (m['target'] as int? ?? 100).clamp(0, 100000);
        return ZikrPreset(
          id: m['id'] as String? ?? 'custom',
          arabic: arabic.isEmpty ? title : arabic,
          transliteration: title,
          meaning: const LocalizedText(
            en: 'Personal Zikr',
            ur: 'ذاتی ذکر',
            ar: 'ذكر شخصي',
          ),
          defaultTarget: target,
        );
      }).toList();
    } catch (_) {
      return [];
    }
  }

  static Future<void> saveCustomZikr(List<ZikrPreset> items) {
    final encoded = jsonEncode(
      items
          .map((z) => {
                'id': z.id,
                'title': z.transliteration,
                'arabic': z.arabic,
                'target': z.defaultTarget,
              })
          .toList(),
    );
    return _store.setString('custom_zikr_v1', encoded);
  }

  static String get selectedQariId => _store.getString('qari_id') ?? 'alafasy';
  static Future<void> setSelectedQariId(String id) =>
      _store.setString('qari_id', id);

  static bool get useHanafi => _store.getBool('madhab_hanafi') ?? true;
  static Future<void> setUseHanafi(bool v) =>
      _store.setBool('madhab_hanafi', v);

  static String get calcMethod => _store.getString('calc_method') ?? 'karachi';
  static Future<void> setCalcMethod(String v) =>
      _store.setString('calc_method', v);

  static String get cityName => _store.getString('city_name') ?? 'Lahore';
  static double get latitude => _store.getDouble('lat') ?? 31.5204;
  static double get longitude => _store.getDouble('lng') ?? 74.3587;

  static Future<void> saveLocation({
    required String name,
    required double lat,
    required double lng,
  }) async {
    await _store.setString('city_name', name);
    await _store.setDouble('lat', lat);
    await _store.setDouble('lng', lng);
  }
}
