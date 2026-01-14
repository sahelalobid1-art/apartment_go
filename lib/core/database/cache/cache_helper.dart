import 'package:shared_preferences/shared_preferences.dart';

class CacheHelper {
  static late SharedPreferences sharedPreferences;

  /// تهيئة الكاش: يجب استدعاء هذه الدالة في ملف main.dart قبل تشغيل التطبيق
  static Future<void> init() async {
    sharedPreferences = await SharedPreferences.getInstance();
  }

  /// دالة عامة لحفظ أي نوع من البيانات المدعومة
  /// (String, int, bool, double, List<String>)
  static Future<bool> saveData({
    required String key,
    required dynamic value,
  }) async {
    if (value is String) return await sharedPreferences.setString(key, value);
    if (value is int) return await sharedPreferences.setInt(key, value);
    if (value is bool) return await sharedPreferences.setBool(key, value);
    if (value is double) return await sharedPreferences.setDouble(key, value);
    if (value is List<String>) return await sharedPreferences.setStringList(key, value);

    return false;
  }

  /// دالة لاسترجاع البيانات
  /// تعيد dynamic لأننا لا نعرف نوع البيانات المخزنة مسبقاً
  static dynamic getData({required String key}) {
    return sharedPreferences.get(key);
  }

  /// دالة لحذف قيمة معينة (مثلاً عند تسجيل الخروج لحذف التوكن)
  static Future<bool> removeData({required String key}) async {
    return await sharedPreferences.remove(key);
  }

  /// دالة للتحقق من وجود مفتاح معين
  static bool containsKey({required String key}) {
    return sharedPreferences.containsKey(key);
  }

  /// دالة لحذف كل البيانات (تصفير الكاش تماماً)
  static Future<bool> clearData() async {
    return await sharedPreferences.clear();
  }
}
