import 'package:equatable/equatable.dart';

class UserEntity extends Equatable {
  final String token;
  // جعلت هذه الحقول اختيارية (Nullable) لأنه في بعض الأحيان
  // قد يعيد الـ Login التوكن فقط، ونحتاج لجلب البروفايل في طلب منفصل
  final int? id;
  final String? firstName;
  final String? lastName;
  final String? phone;
  final String? userType; // 'tenant' OR 'owner'
  final String? profileImage;

  const UserEntity({
    required this.token,
    this.id,
    this.firstName,
    this.lastName,
    this.phone,
    this.userType,
    this.profileImage,
  });

  @override
  List<Object?> get props => [
        token,
        id,
        firstName,
        lastName,
        phone,
        userType,
        profileImage,
      ];
}
