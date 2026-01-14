import 'dart:io'; // ضروري للتعامل مع ملفات الصور
import 'package:equatable/equatable.dart';

// ... (SendOtpParams و LoginParams تبقى كما هي) ...

class SendOtpParams extends Equatable {
  final String phone;
  const SendOtpParams({required this.phone});
  @override
  List<Object?> get props => [phone];
}

class LoginParams extends Equatable {
  final String phone;
  final String otp;
  final String? fcmToken;
  const LoginParams({required this.phone, required this.otp, this.fcmToken});
  @override
  List<Object?> get props => [phone, otp, fcmToken];
}

// === الإضافة الجديدة ===
class RegisterParams extends Equatable {
  final String phone;
  final String userType; // 'tenant' or 'owner'
  final String otp;
  final String firstName;
  final String lastName;
  final String birthDate; // Format: YYYY-MM-DD
  final File? profileImage;
  final File? idImage;

  const RegisterParams({
    required this.phone,
    required this.userType,
    required this.otp,
    required this.firstName,
    required this.lastName,
    required this.birthDate,
    this.profileImage,
    this.idImage,
  });

  @override
  List<Object?> get props => [
        phone,
        userType,
        otp,
        firstName,
        lastName,
        birthDate,
        profileImage,
        idImage,
      ];
}
