import 'package:shared_preferences/shared_preferences.dart';
import 'app_strings.dart';

class AppStorage {
  static late SharedPreferences _prefs;

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  static bool get isDarkMode => _prefs.getBool('is_dark') ?? true;
  static Future<void> setDarkMode(bool v) => _prefs.setBool('is_dark', v);

  static AppLang get language {
    final code = _prefs.getString('lang') ?? 'en';
    return AppLang.values.firstWhere(
      (e) => e.name == code,
      orElse: () => AppLang.en,
    );
  }

  static Future<void> setLanguage(AppLang lang) =>
      _prefs.setString('lang', lang.name);

  static int getAdhkarCount(String id) => _prefs.getInt('adhkar_$id') ?? 0;
  static Future<void> setAdhkarCount(String id, int v) =>
      _prefs.setInt('adhkar_$id', v);

  static int get tasbeehIndex => _prefs.getInt('tb_index') ?? 0;
  static Future<void> setTasbeehIndex(int v) => _prefs.setInt('tb_index', v);

  static int get tasbeehCount => _prefs.getInt('tb_count') ?? 0;
  static Future<void> setTasbeehCount(int v) => _prefs.setInt('tb_count', v);

  static int get tasbeehTarget => _prefs.getInt('tb_target') ?? 33;
  static Future<void> setTasbeehTarget(int v) => _prefs.setInt('tb_target', v);

  static int get tasbeehTotal => _prefs.getInt('tb_total') ?? 0;
  static Future<void> setTasbeehTotal(int v) => _prefs.setInt('tb_total', v);

  static int get tasbeehCycles => _prefs.getInt('tb_cycles') ?? 0;
  static Future<void> setTasbeehCycles(int v) => _prefs.setInt('tb_cycles', v);

  static String get selectedQariId => _prefs.getString('qari_id') ?? 'alafasy';
  static Future<void> setSelectedQariId(String id) =>
      _prefs.setString('qari_id', id);

  static bool get useHanafi => _prefs.getBool('madhab_hanafi') ?? true;
  static Future<void> setUseHanafi(bool v) => _prefs.setBool('madhab_hanafi', v);

  static String get calcMethod => _prefs.getString('calc_method') ?? 'karachi';
  static Future<void> setCalcMethod(String v) =>
      _prefs.setString('calc_method', v);

  static String get cityName => _prefs.getString('city_name') ?? 'Lahore';
  static double get latitude => _prefs.getDouble('lat') ?? 31.5204;
  static double get longitude => _prefs.getDouble('lng') ?? 74.3587;

  static Future<void> saveLocation({
    required String name,
    required double lat,
    required double lng,
  }) async {
    await _prefs.setString('city_name', name);
    await _prefs.setDouble('lat', lat);
    await _prefs.setDouble('lng', lng);
  }
}
