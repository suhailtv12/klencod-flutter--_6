import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/prayer_times_model.dart';

class StorageService {
  static SharedPreferences? _prefs;

  static Future<void> init() async {
    _prefs ??= await SharedPreferences.getInstance();
  }

  static bool get isDarkMode => _prefs?.getBool('dark_mode') ?? true;
  static Future<void> setDarkMode(bool v) async =>
      _prefs?.setBool('dark_mode', v);

  static String get city => _prefs?.getString('city') ?? 'Mecca';
  static Future<void> setCity(String v) async => _prefs?.setString('city', v);

  static String get country => _prefs?.getString('country') ?? 'Saudi Arabia';
  static Future<void> setCountry(String v) async =>
      _prefs?.setString('country', v);

  static int get method => _prefs?.getInt('method') ?? 4;
  static Future<void> setMethod(int v) async => _prefs?.setInt('method', v);

  static int get school => _prefs?.getInt('school') ?? 0;
  static Future<void> setSchool(int v) async => _prefs?.setInt('school', v);

  static bool get useCoords => _prefs?.getBool('use_coords') ?? false;
  static Future<void> setUseCoords(bool v) async =>
      _prefs?.setBool('use_coords', v);

  static double? get lat => _prefs?.getDouble('lat');
  static double? get lng => _prefs?.getDouble('lng');
  static Future<void> setCoords(double lat, double lng) async {
    await _prefs?.setDouble('lat', lat);
    await _prefs?.setDouble('lng', lng);
    await _prefs?.setBool('use_coords', true);
  }

  static int get hijriOffset => _prefs?.getInt('hijri_offset') ?? 0;
  static Future<void> setHijriOffset(int v) async =>
      _prefs?.setInt('hijri_offset', v);

  static String get selectedAdhanUrl =>
      _prefs?.getString('adhan_url') ??
      'https://cdn.aladhan.com/audio/adhans/a1.mp3';
  static Future<void> setSelectedAdhanUrl(String v) async =>
      _prefs?.setString('adhan_url', v);

  static String get selectedAdhanName =>
      _prefs?.getString('adhan_name') ?? 'الأذان الافتراضي (AlAdhan CDN)';
  static Future<void> setSelectedAdhanName(String v) async =>
      _prefs?.setString('adhan_name', v);

  static List<String> get favAdhkar =>
      _prefs?.getStringList('fav_adhkar') ?? [];
  static Future<void> setFavAdhkar(List<String> v) async =>
      _prefs?.setStringList('fav_adhkar', v);

  static List<String> get favHadith =>
      _prefs?.getStringList('fav_hadith') ?? [];
  static Future<void> setFavHadith(List<String> v) async =>
      _prefs?.setStringList('fav_hadith', v);

  static Future<void> savePrayerCache(PrayerTimesModel model) async {
    await _prefs?.setString('prayer_cache', jsonEncode(model.toJson()));
  }

  static PrayerTimesModel? getPrayerCache() {
    final raw = _prefs?.getString('prayer_cache');
    if (raw == null || raw.isEmpty) return null;
    try {
      return PrayerTimesModel.fromJson(
        jsonDecode(raw) as Map<String, dynamic>,
        isCached: true,
      );
    } catch (_) {
      return null;
    }
  }
}
