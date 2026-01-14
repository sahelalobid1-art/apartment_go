import 'package:dio/dio.dart';
import 'error_model.dart';

// استثناء السيرفر (API)
class ServerException implements Exception {
  final ErrorModel errorModel;

  const ServerException({required this.errorModel});
}

// استثناء الكاش (Local Storage)
class CacheException implements Exception {
  final String errorMessage;

  const CacheException({required this.errorMessage});
}

// الدالة المسؤولة عن تحليل أخطاء Dio
void handleDioException(DioException e) {
  switch (e.type) {
    case DioExceptionType.connectionTimeout:
      throw const ServerException(
        errorModel: ErrorModel(errorMessage: "انتهت مهلة الاتصال بالخادم"),
      );

    case DioExceptionType.sendTimeout:
      throw const ServerException(
        errorModel: ErrorModel(errorMessage: "انتهت مهلة إرسال البيانات للخادم"),
      );

    case DioExceptionType.receiveTimeout:
      throw const ServerException(
        errorModel: ErrorModel(errorMessage: "انتهت مهلة استقبال البيانات من الخادم"),
      );

    case DioExceptionType.badCertificate:
      throw const ServerException(
        errorModel: ErrorModel(errorMessage: "شهادة الأمان غير صالحة"),
      );

    case DioExceptionType.cancel:
      throw const ServerException(
        errorModel: ErrorModel(errorMessage: "تم إلغاء الطلب من قبل المستخدم"),
      );

    case DioExceptionType.connectionError:
      throw const ServerException(
        errorModel: ErrorModel(errorMessage: "لا يوجد اتصال بالإنترنت"),
      );

    case DioExceptionType.badResponse:
      // هنا نتعامل مع الأكواد القادمة من الباك إند (400, 401, 403, 404, 500)
      switch (e.response?.statusCode) {
        case 400: // Bad Request
        case 401: // Unauthorized
        case 403: // Forbidden
        case 404: // Not Found
        case 409: // Conflict
        case 422: // Unprocessable Entity (Validation Errors)
          try {
            throw ServerException(
              errorModel: ErrorModel.fromJson(e.response!.data),
            );
          } catch (error) {
            // في حال فشل تحويل الـ JSON نرمي الخطأ الافتراضي
             throw const ServerException(
              errorModel: ErrorModel(errorMessage: "حدث خطأ غير متوقع في البيانات"),
            );
          }
          
        case 500: // Internal Server Error
          throw const ServerException(
            errorModel: ErrorModel(errorMessage: "حدث خطأ في الخادم، يرجى المحاولة لاحقاً"),
          );
          
        case 503: // Service Unavailable
          throw const ServerException(
            errorModel: ErrorModel(errorMessage: "الخادم غير متاح حالياً"),
          );
          
        default:
          throw const ServerException(
            errorModel: ErrorModel(errorMessage: "حدث خطأ غير معروف"),
          );
      }

    case DioExceptionType.unknown:
      if (e.message != null && e.message!.contains('SocketException')) {
         throw const ServerException(
          errorModel: ErrorModel(errorMessage: "لا يوجد اتصال بالإنترنت"),
        );
      }
      throw const ServerException(
        errorModel: ErrorModel(errorMessage: "حدث خطأ غير متوقع، حاول مرة أخرى"),
      );
  }
}
