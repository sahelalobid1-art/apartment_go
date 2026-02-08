import 'package:equatable/equatable.dart';
import '../../domain/entities/owner_apartment_entity.dart';

enum OwnerApartmentsRequestState { initial, loading, loaded, error }

class OwnerApartmentsState extends Equatable {
  final List<OwnerApartmentEntity> apartments;
  final OwnerApartmentsRequestState apartmentsState;
  final String message;
  
  final OwnerApartmentsRequestState createState;
  final String createMessage;
  
  final OwnerApartmentsRequestState updateState;
  final String updateMessage;
  
  final OwnerApartmentsRequestState deleteState;
  final String deleteMessage;

  const OwnerApartmentsState({
    this.apartments = const [],
    this.apartmentsState = OwnerApartmentsRequestState.initial,
    this.message = '',
    this.createState = OwnerApartmentsRequestState.initial,
    this.createMessage = '',
    this.updateState = OwnerApartmentsRequestState.initial,
    this.updateMessage = '',
    this.deleteState = OwnerApartmentsRequestState.initial,
    this.deleteMessage = '',
  });

  OwnerApartmentsState copyWith({
    List<OwnerApartmentEntity>? apartments,
    OwnerApartmentsRequestState? apartmentsState,
    String? message,
    OwnerApartmentsRequestState? createState,
    String? createMessage,
    OwnerApartmentsRequestState? updateState,
    String? updateMessage,
    OwnerApartmentsRequestState? deleteState,
    String? deleteMessage,
  }) {
    return OwnerApartmentsState(
      apartments: apartments ?? this.apartments,
      apartmentsState: apartmentsState ?? this.apartmentsState,
      message: message ?? this.message,
      createState: createState ?? this.createState,
      createMessage: createMessage ?? this.createMessage,
      updateState: updateState ?? this.updateState,
      updateMessage: updateMessage ?? this.updateMessage,
      deleteState: deleteState ?? this.deleteState,
      deleteMessage: deleteMessage ?? this.deleteMessage,
    );
  }

  @override
  List<Object> get props => [
        apartments,
        apartmentsState,
        message,
        createState,
        createMessage,
        updateState,
        updateMessage,
        deleteState,
        deleteMessage,
      ];
}