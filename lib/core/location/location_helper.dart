import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';

class LocationHelper {
  /// التحقق من الصلاحيات وجلب الموقع الحالي
  static Future<Position> _determinePosition() async {
    bool serviceEnabled;
    LocationPermission permission;

    // 1. التحقق من تفعيل الـ GPS
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      throw Exception('Location services are disabled.');
    }

    // 2. التحقق من الصلاحيات
    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        throw Exception('Location permissions are denied');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      throw Exception(
          'Location permissions are permanently denied, we cannot request permissions.');
    }

    // 3. جلب الموقع الحالي
    return await Geolocator.getCurrentPosition();
  }

  /// جلب اسم المدينة والدولة بناءً على الإحداثيات
  static Future<String> getCurrentAddress({required String langCode}) async {
    try {
      Position position = await _determinePosition();
      
      // تحويل الإحداثيات إلى عنوان (Geocoding)
      // قمنا بإزالة localeIdentifier لحل مشكلة التوافق
      // ستقوم المكتبة بإرجاع العنوان بناءً على لغة نظام الهاتف
      List<Placemark> placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );

      if (placemarks.isNotEmpty) {
        Placemark place = placemarks[0];
        // تنسيق: المدينة، الدولة (مثال: Damascus, Syria)
        return "${place.locality}, ${place.country}"; 
      }
      return "";
    } catch (e) {
      return ""; 
    }
  }
}
