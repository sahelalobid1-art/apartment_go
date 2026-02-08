import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../domain/entities/user_entity.dart';

import '../../../../core/params/params.dart';
import '../../../../core/database/cache/cache_helper.dart'; 
import '../../domain/usecases/login_usecase.dart';
import '../../domain/usecases/register_usecase.dart';
import 'user_state.dart';

class UserCubit extends Cubit<UserState> {
  final LoginUseCase loginUseCase;
  final RegisterUseCase registerUseCase;

  UserCubit({required this.loginUseCase, required this.registerUseCase}) : super(UserInitial());

  static UserCubit get(BuildContext context) => BlocProvider.of(context);

  final GlobalKey<FormState> signInFormKey = GlobalKey<FormState>();
  final GlobalKey<FormState> signUpFormKey = GlobalKey<FormState>();

  final TextEditingController phoneController = TextEditingController();
  final TextEditingController otpController = TextEditingController();
  
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController birthDateController = TextEditingController();
  
  String userType = 'tenant';
  File? profileImage;
  File? idImage;
  
  final ImagePicker _picker = ImagePicker();
  String _verificationId = "";

  Future<void> _saveUserDataToCache(UserEntity user) async {
    try {
      if (user.token.isNotEmpty) {
        await CacheHelper.saveData(key: 'token', value: user.token);
      }
      
      if (user.userType != null && user.userType!.isNotEmpty) {
        await CacheHelper.saveData(key: 'user_type', value: user.userType);
      }
      
      if (user.id != null) {
        await CacheHelper.saveData(key: 'user_id', value: user.id);
      }
      
      if (user.phone != null && user.phone!.isNotEmpty) {
        await CacheHelper.saveData(key: 'user_phone', value: user.phone);
      }
      
      if (user.firstName != null && user.firstName!.isNotEmpty) {
        await CacheHelper.saveData(key: 'user_first_name', value: user.firstName);
      }
      
      if (user.lastName != null && user.lastName!.isNotEmpty) {
        await CacheHelper.saveData(key: 'user_last_name', value: user.lastName);
      }
      
      print('User data saved to cache. User type: ${user.userType}');
    } catch (e) {
      print('Error saving user data to cache: $e');
    }
  }

  Future<UserEntity?> _loadUserDataFromCache() async {
    try {
      final token = await CacheHelper.getData(key: 'token');
      final userType = await CacheHelper.getData(key: 'user_type');
      final userId = await CacheHelper.getData(key: 'user_id');
      final phone = await CacheHelper.getData(key: 'user_phone');
      final firstName = await CacheHelper.getData(key: 'user_first_name');
      final lastName = await CacheHelper.getData(key: 'user_last_name');
      
      if (token != null) {
        return UserEntity(
          token: token.toString(),
          id: userId != null ? int.tryParse(userId.toString()) : null,
          firstName: firstName?.toString(),
          lastName: lastName?.toString(),
          phone: phone?.toString(),
          userType: userType?.toString(),
        );
      }
    } catch (e) {
      print('Error loading user data from cache: $e');
    }
    return null;
  }


  Future<void> pickImage({required bool isProfileImage}) async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      if (isProfileImage) {
        profileImage = File(image.path);
      } else {
        idImage = File(image.path);
      }
      emit(UserImagePickedSuccess());
    } else {
      emit(UserImagePickedFailure());
    }
  }

  void changeUserType(String type) {
    userType = type;
    emit(UserTypeChanged(type)); 
  }

  // --- Firebase ---
  Future<void> sendOtp() async {
    emit(SendOtpLoading());
    try {
      await FirebaseAuth.instance.verifyPhoneNumber(
        phoneNumber: phoneController.text, 
        verificationCompleted: (PhoneAuthCredential credential) async {
          await FirebaseAuth.instance.signInWithCredential(credential);
          _loginWithLaravel(); 
        },
        verificationFailed: (FirebaseAuthException e) {
          emit(SendOtpFailure(errMessage: e.message ?? "Error"));
        },
        codeSent: (String vId, int? token) {
          _verificationId = vId;
          emit(const SendOtpSuccess(message: "OTP Sent"));
        },
        codeAutoRetrievalTimeout: (String vId) => _verificationId = vId,
        timeout: const Duration(seconds: 60),
      );
    } catch (e) {
      emit(SendOtpFailure(errMessage: e.toString()));
    }
  }

  Future<void> verifyOtpAndLogin() async {
    emit(LoginLoading());
    try {
      PhoneAuthCredential credential = PhoneAuthProvider.credential(
        verificationId: _verificationId,
        smsCode: otpController.text,
      );
      await FirebaseAuth.instance.signInWithCredential(credential);
      await _loginWithLaravel();
    } on FirebaseAuthException catch (e) {
       emit(LoginFailure(errMessage: e.message ?? "Invalid OTP"));
    } catch (e) {
       emit(LoginFailure(errMessage: "Unexpected Error"));
    }
  }

  Future<void> _loginWithLaravel() async {
    final response = await loginUseCase(
      LoginParams(phone: phoneController.text, otp: "firebase"),
    );
    response.fold(
      (failure) {
        if (failure.errMessage.toLowerCase().contains('not approved') || 
            failure.errMessage.toLowerCase().contains('pending')) {
          emit(const AuthPending(message: "Waiting for approval"));
        } else {
          emit(LoginFailure(errMessage: failure.errMessage));
        }
      },
      (user) async {
        await _saveUserDataToCache(user);
        emit(LoginSuccess(user: user));
      },
    );
  }

  Future<void> register() async {
    emit(RegisterLoading());
    final response = await registerUseCase(
      RegisterParams(
        phone: phoneController.text,
        userType: userType, 
        otp: "firebase",
        firstName: firstNameController.text,
        lastName: lastNameController.text,
        birthDate: birthDateController.text,
        profileImage: profileImage,
        idImage: idImage,
      ),
    );

    response.fold(
      (failure) => emit(RegisterFailure(errMessage: failure.errMessage)),
      (user) async {
        await _saveUserDataToCache(user);
        emit(const AuthPending(message: "Account created! Waiting for approval."));
      },
    );
  }


  Future<void> logout() async {
    try {

      await CacheHelper.removeData(key: 'token');
      await CacheHelper.removeData(key: 'user_type');
      await CacheHelper.removeData(key: 'user_id');
      await CacheHelper.removeData(key: 'user_phone');
      await CacheHelper.removeData(key: 'user_first_name');
      await CacheHelper.removeData(key: 'user_last_name');
      
      phoneController.clear();
      otpController.clear();
      firstNameController.clear();
      lastNameController.clear();
      birthDateController.clear();
      
      profileImage = null;
      idImage = null;
      userType = 'tenant';
      
      emit(UserInitial());
      print('User logged out successfully');
    } catch (e) {
      print('Error during logout: $e');
    }
  }

  // Future<void> checkIfUserLoggedIn() async {
  //   emit(UserLoading());
  //   final user = await _loadUserDataFromCache();
  //   if (user != null && user.token.isNotEmpty) {
  //     emit(LoginSuccess(user: user));
  //   } else {
  //     emit(UserInitial());
  //   }
  // }
}