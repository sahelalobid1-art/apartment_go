import 'package:equatable/equatable.dart';
import '../../domain/entities/user_entity.dart';

abstract class UserState extends Equatable {
  const UserState();
  @override
  List<Object> get props => [];
}

class UserInitial extends UserState {}

// --- حالات تغيير الواجهة التفاعلية ---
class UserTypeChanged extends UserState {
  final String userType;
  const UserTypeChanged(this.userType);
  @override
  List<Object> get props => [userType];
}

class UserImagePickedSuccess extends UserState {}
class UserImagePickedFailure extends UserState {}

// --- حالات المصادقة ---
class SendOtpLoading extends UserState {}
class SendOtpSuccess extends UserState {
  final String message;
  const SendOtpSuccess({required this.message});
  @override
  List<Object> get props => [message];
}
class SendOtpFailure extends UserState {
  final String errMessage;
  const SendOtpFailure({required this.errMessage});
  @override
  List<Object> get props => [errMessage];
}

class LoginLoading extends UserState {}
class LoginSuccess extends UserState {
  final UserEntity user;
  const LoginSuccess({required this.user});
  @override
  List<Object> get props => [user];
}

// حالة جديدة: بانتظار الموافقة
class AuthPending extends UserState {
  final String message;
  const AuthPending({required this.message});
  @override
  List<Object> get props => [message];
}

class LoginFailure extends UserState {
  final String errMessage;
  const LoginFailure({required this.errMessage});
  @override
  List<Object> get props => [errMessage];
}

class RegisterLoading extends UserState {}
class RegisterSuccess extends UserState {
  final UserEntity user;
  const RegisterSuccess({required this.user});
  @override
  List<Object> get props => [user];
}
class RegisterFailure extends UserState {
  final String errMessage;
  const RegisterFailure({required this.errMessage});
  @override
  List<Object> get props => [errMessage];
}
