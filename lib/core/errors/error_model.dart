import 'package:equatable/equatable.dart';

class ErrorModel extends Equatable {
  final int? statusCode;
  final String errorMessage;
  final Map<String, dynamic>? errors; // لحفظ أخطاء الـ Validation التفصيلية

  const ErrorModel({
    this.statusCode,
    required this.errorMessage,
    this.errors,
  });

  factory ErrorModel.fromJson(Map<String, dynamic> json) {
    // منطق لاستخراج الرسالة بشكل ذكي
    String message = json['message'] ?? json['error'] ?? "حدث خطأ غير متوقع";

    // في حال كان هناك Validation Errors من لارافيل، نحاول دمج أول خطأ مع الرسالة
    // مثال: إذا كان هناك خطأ في الهاتف، ستكون الرسالة: "قيمة الهاتف غير صحيحة"
    if (json.containsKey('errors') && json['errors'] != null) {
      Map<String, dynamic> validationErrors = json['errors'];
      if (validationErrors.isNotEmpty) {
        // نأخذ أول قائمة أخطاء لأول حقل (مثلاً phone)
        final firstKey = validationErrors.keys.first;
        final firstErrorList = validationErrors[firstKey];
        
        if (firstErrorList is List && firstErrorList.isNotEmpty) {
          message = "$message: ${firstErrorList.first}";
        }
      }
    }

    return ErrorModel(
      statusCode: json['status_code'], // قد لا يرسله الباك اند دائماً
      errorMessage: message,
      errors: json['errors'],
    );
  }

  @override
  List<Object?> get props => [statusCode, errorMessage, errors];
}
