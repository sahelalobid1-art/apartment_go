import 'dart:io';
import 'package:dio/dio.dart';
import '../../../../../core/database/api/api_consumer.dart';
import '../../../../../core/database/api/end_points.dart';
import 'package:apartment_go/features/auth/data/models/user_model.dart';

abstract class ProfileRemoteDataSource {
  Future<UserModel> getProfile();
  Future<UserModel> updateProfile({
    String? firstName,
    String? lastName,
    File? profileImage,
  });
}

class ProfileRemoteDataSourceImpl implements ProfileRemoteDataSource {
  final ApiConsumer apiConsumer;

  ProfileRemoteDataSourceImpl({required this.apiConsumer});

  @override
  Future<UserModel> getProfile() async {
    final response = await apiConsumer.get(EndPoints.profile);
    return UserModel.fromJson(response['data']);
  }

  @override
  Future<UserModel> updateProfile({
    String? firstName,
    String? lastName,
    File? profileImage,
  }) async {
    Map<String, dynamic> body = {};

    if (firstName != null) body['first_name'] = firstName;
    if (lastName != null) body['last_name'] = lastName;
    
    if (profileImage != null) {
      String fileName = profileImage.path.split('/').last;
      body['profile_image'] = await MultipartFile.fromFile(
        profileImage.path,
        filename: fileName,
      );
    }

    final response = await apiConsumer.post(
      EndPoints.profile,
      body: body,
      isFormData: profileImage != null,
    );

    return UserModel.fromJson(response['data']);
  }
}