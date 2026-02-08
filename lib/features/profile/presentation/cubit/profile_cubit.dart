import 'dart:io';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/database/cache/cache_helper.dart';
import '../../domain/usecases/get_profile_usecase.dart';
import '../../domain/usecases/update_profile_usecase.dart';
import 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  final GetProfileUseCase getProfileUseCase;
  final UpdateProfileUseCase updateProfileUseCase;

  ProfileCubit({
    required this.getProfileUseCase,
    required this.updateProfileUseCase,
  }) : super(const ProfileState());

  static ProfileCubit get(context) => BlocProvider.of(context);

  Future<void> getProfile() async {
    emit(state.copyWith(profileState: ProfileRequestState.loading));
    
    final result = await getProfileUseCase();
    
    result.fold(
      (failure) => emit(state.copyWith(
        profileState: ProfileRequestState.error,
        message: failure.errMessage,
      )),
      (user) => emit(state.copyWith(
        profileState: ProfileRequestState.loaded,
        user: user,
      )),
    );
  }

  Future<void> updateProfile({
    String? firstName,
    String? lastName,
    File? profileImage,
  }) async {
    emit(state.copyWith(updateState: ProfileRequestState.loading));
    
    final result = await updateProfileUseCase(
      firstName: firstName,
      lastName: lastName,
      profileImage: profileImage,
    );
    
    result.fold(
      (failure) => emit(state.copyWith(
        updateState: ProfileRequestState.error,
        updateMessage: failure.errMessage,
      )),
      (user) {
        emit(state.copyWith(
          updateState: ProfileRequestState.loaded,
          updateMessage: "profile_updated",
          user: user,
        ));
        // تحديث الكاش
        CacheHelper.saveData(key: 'first_name', value: user.firstName);
        CacheHelper.saveData(key: 'last_name', value: user.lastName);
      },
    );
  }

  void logout() {
    CacheHelper.removeData(key: 'token');
    CacheHelper.removeData(key: 'user_type');
    CacheHelper.removeData(key: 'first_name');
    CacheHelper.removeData(key: 'last_name');
    CacheHelper.removeData(key: 'phone');
  }

  void resetUpdateState() {
    emit(state.copyWith(
      updateState: ProfileRequestState.initial,
      updateMessage: '',
    ));
  }
}