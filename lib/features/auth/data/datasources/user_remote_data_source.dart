import 'package:dio/dio.dart';
import '../../../../core/database/api/api_consumer.dart';
import '../../../../core/database/api/end_points.dart';
import '../../../../core/params/params.dart';
import '../models/user_model.dart';

abstract class UserRemoteDataSource {
  Future<String> sendOtp(SendOtpParams params);
  Future<UserModel> login(LoginParams params);
  Future<UserModel> register(RegisterParams params);
}

class UserRemoteDataSourceImpl implements UserRemoteDataSource {
  final ApiConsumer apiConsumer;

  UserRemoteDataSourceImpl({required this.apiConsumer});

  @override
  Future<String> sendOtp(SendOtpParams params) async {
    final response = await apiConsumer.post(
      EndPoints.sendOtp,
      body: {
        ApiKeys.phone: params.phone,
      },
    );
    // نفترض أن الرسالة موجودة في مفتاح message أو تعود مباشرة
    return response[ApiKeys.errorMessage] ?? "OTP Sent Successfully";
  }

  @override
  Future<UserModel> login(LoginParams params) async {
    final response = await apiConsumer.post(
      EndPoints.login,
      body: {
        ApiKeys.phone: params.phone,
        ApiKeys.otp: params.otp,
        if (params.fcmToken != null) ApiKeys.fcmToken: params.fcmToken,
      },
    );
    return UserModel.fromJson(response);
  }

  @override
  Future<UserModel> register(RegisterParams params) async {
    final response = await apiConsumer.post(
      EndPoints.register,
      isFormData: true, // تفعيل رفع الملفات
      body: {
        ApiKeys.phone: params.phone,
        ApiKeys.userType: params.userType,
        ApiKeys.otp: params.otp,
        ApiKeys.firstName: params.firstName,
        ApiKeys.lastName: params.lastName,
        ApiKeys.birthDate: params.birthDate,
        
        // معالجة صورة البروفايل
        if (params.profileImage != null)
          ApiKeys.profileImage: await MultipartFile.fromFile(
            params.profileImage!.path,
            filename: params.profileImage!.path.split('/').last,
          ),
          
        // معالجة صورة الهوية
        if (params.idImage != null)
          ApiKeys.idImage: await MultipartFile.fromFile(
            params.idImage!.path,
            filename: params.idImage!.path.split('/').last,
          ),
      },
    );
    return UserModel.fromJson(response);
  }
}
