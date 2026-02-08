import 'package:equatable/equatable.dart';
import '../../../auth/domain/entities/user_entity.dart';

enum ProfileRequestState { initial, loading, loaded, error }

class ProfileState extends Equatable {
  final UserEntity? user;
  final ProfileRequestState profileState;
  final String message;
  
  final ProfileRequestState updateState;
  final String updateMessage;

  const ProfileState({
    this.user,
    this.profileState = ProfileRequestState.initial,
    this.message = '',
    this.updateState = ProfileRequestState.initial,
    this.updateMessage = '',
  });

  ProfileState copyWith({
    UserEntity? user,
    ProfileRequestState? profileState,
    String? message,
    ProfileRequestState? updateState,
    String? updateMessage,
  }) {
    return ProfileState(
      user: user ?? this.user,
      profileState: profileState ?? this.profileState,
      message: message ?? this.message,
      updateState: updateState ?? this.updateState,
      updateMessage: updateMessage ?? this.updateMessage,
    );
  }

  @override
  List<Object?> get props => [
        user,
        profileState,
        message,
        updateState,
        updateMessage,
      ];
}