import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../../../core/params/params.dart';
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
  File? idImage; // === تمت الإعادة ===
  
  final ImagePicker _picker = ImagePicker();
  String _verificationId = ""; 

  // --- Logic ---

  // دالة موحدة لاختيار الصور
  Future<void> pickImage({required bool isProfileImage}) async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      if (isProfileImage) {
        profileImage = File(image.path);
      } else {
        idImage = File(image.path); // تخزين صورة الهوية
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
      (user) => emit(LoginSuccess(user: user)),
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
        idImage: idImage, // === إرسال صورة الهوية ===
      ),
    );

    response.fold(
      (failure) => emit(RegisterFailure(errMessage: failure.errMessage)),
      (user) {
        emit(const AuthPending(message: "Account created! Waiting for approval."));
      },
    );
  }
}
