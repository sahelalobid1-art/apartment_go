import '../../../../core/database/api/end_points.dart'; // تأكد من المسار
import '../../domain/entities/user_entity.dart';

class UserModel extends UserEntity {
  const UserModel({
    required super.token,
    super.id,
    super.firstName,
    super.lastName,
    super.phone,
    super.userType,
    super.profileImage,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    // في استجابات المصادقة (Auth)، غالباً ما تكون بيانات المستخدم داخل مفتاح "user"
    final userData = json[ApiKeys.user] ?? json;

    return UserModel(
      token: json[ApiKeys.token] ?? "",
      id: userData[ApiKeys.id],
      firstName: userData[ApiKeys.firstName],
      lastName: userData[ApiKeys.lastName],
      phone: userData[ApiKeys.phone],
      userType: userData[ApiKeys.userType],
      profileImage: userData[ApiKeys.profileImage],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      ApiKeys.token: token,
      ApiKeys.id: id,
      ApiKeys.firstName: firstName,
      ApiKeys.lastName: lastName,
      ApiKeys.phone: phone,
      ApiKeys.userType: userType,
      ApiKeys.profileImage: profileImage,
    };
  }
}
