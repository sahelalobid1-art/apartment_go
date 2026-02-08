import 'package:dio/dio.dart';
import '../../../../core/database/api/api_consumer.dart';
import '../../../../core/database/api/end_points.dart';
import '../../../../core/params/params.dart';
import '../../../../core/database/api/token_storage.dart';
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

    return response[ApiKeys.errorMessage] ??
        response['message'] ??
        "OTP Sent Successfully";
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

    final token =
        response['token'] ?? response['access_token'] ?? response['jwt'];

    if (token != null) {
      TokenStorage.saveToken(token);
    }

    final userJson =
        response['data'] ?? response['user'] ?? response;

    return UserModel.fromJson(userJson);
  }

  @override
  Future<UserModel> register(RegisterParams params) async {
    final response = await apiConsumer.post(
      EndPoints.register,
      isFormData: true,
      body: {
        ApiKeys.phone: params.phone,
        ApiKeys.userType: params.userType,
        ApiKeys.otp: params.otp,
        ApiKeys.firstName: params.firstName,
        ApiKeys.lastName: params.lastName,
        ApiKeys.birthDate: params.birthDate,

        if (params.profileImage != null)
          ApiKeys.profileImage: await MultipartFile.fromFile(
            params.profileImage!.path,
            filename: params.profileImage!.path.split('/').last,
          ),

        if (params.idImage != null)
          ApiKeys.idImage: await MultipartFile.fromFile(
            params.idImage!.path,
            filename: params.idImage!.path.split('/').last,
          ),
      },
    );

    final token =
        response['token'] ?? response['access_token'] ?? response['jwt'];

    if (token != null) {
      TokenStorage.saveToken(token);
    }

    final userJson =
        response['data'] ?? response['user'] ?? response;

    return UserModel.fromJson(userJson);
  }
}
