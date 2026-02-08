import 'package:equatable/equatable.dart';
import '../../domain/entities/apartment_entity.dart';

enum ApartmentsRequestState { loading, loaded, error, empty }

class ApartmentsState extends Equatable {
  final List<ApartmentEntity> apartments;
  final ApartmentsRequestState apartmentsState;
  final String apartmentsMessage;

  final ApartmentEntity? selectedApartment;
  final ApartmentsRequestState apartmentDetailsState;
  final String apartmentDetailsMessage;

  final List<ApartmentEntity> myApartments;
  final ApartmentsRequestState myApartmentsState;
  final String myApartmentsMessage;

  final bool isOperationLoading; 
  final bool isOperationSuccess;
  final String operationMessage;

  const ApartmentsState({
    this.apartments = const [],
    this.apartmentsState = ApartmentsRequestState.loading,
    this.apartmentsMessage = '',
    
    this.selectedApartment,
    this.apartmentDetailsState = ApartmentsRequestState.loading,
    this.apartmentDetailsMessage = '',

    this.myApartments = const [],
    this.myApartmentsState = ApartmentsRequestState.loading,
    this.myApartmentsMessage = '',

    this.isOperationLoading = false,
    this.isOperationSuccess = false,
    this.operationMessage = '',
  });

  ApartmentsState copyWith({
    List<ApartmentEntity>? apartments,
    ApartmentsRequestState? apartmentsState,
    String? apartmentsMessage,
    
    ApartmentEntity? selectedApartment,
    ApartmentsRequestState? apartmentDetailsState,
    String? apartmentDetailsMessage,

    List<ApartmentEntity>? myApartments,
    ApartmentsRequestState? myApartmentsState,
    String? myApartmentsMessage,

    bool? isOperationLoading,
    bool? isOperationSuccess,
    String? operationMessage,
  }) {
    return ApartmentsState(
      apartments: apartments ?? this.apartments,
      apartmentsState: apartmentsState ?? this.apartmentsState,
      apartmentsMessage: apartmentsMessage ?? this.apartmentsMessage,
      
      selectedApartment: selectedApartment ?? this.selectedApartment,
      apartmentDetailsState: apartmentDetailsState ?? this.apartmentDetailsState,
      apartmentDetailsMessage: apartmentDetailsMessage ?? this.apartmentDetailsMessage,

      myApartments: myApartments ?? this.myApartments,
      myApartmentsState: myApartmentsState ?? this.myApartmentsState,
      myApartmentsMessage: myApartmentsMessage ?? this.myApartmentsMessage,

      isOperationLoading: isOperationLoading ?? this.isOperationLoading,
      isOperationSuccess: isOperationSuccess ?? this.isOperationSuccess,
      operationMessage: operationMessage ?? this.operationMessage,
    );
  }

  @override
  List<Object?> get props => [
        apartments,
        apartmentsState,
        apartmentsMessage,
        selectedApartment,
        apartmentDetailsState,
        apartmentDetailsMessage,
        myApartments,
        myApartmentsState,
        myApartmentsMessage,
        isOperationLoading,
        isOperationSuccess,
        operationMessage,
      ];
}
