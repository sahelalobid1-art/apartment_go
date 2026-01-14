import 'package:equatable/equatable.dart';
import '../../domain/entities/apartment_entity.dart';

enum ApartmentsRequestState { loading, loaded, error, empty }

class ApartmentsState extends Equatable {
  // 1. قائمة الشقق العامة (للمستأجر)
  final List<ApartmentEntity> apartments;
  final ApartmentsRequestState apartmentsState;
  final String apartmentsMessage;

  // 2. تفاصيل شقة محددة (عند الدخول لصفحة التفاصيل)
  final ApartmentEntity? selectedApartment;
  final ApartmentsRequestState apartmentDetailsState;
  final String apartmentDetailsMessage;

  // 3. شقق المالك (My Apartments)
  final List<ApartmentEntity> myApartments;
  final ApartmentsRequestState myApartmentsState;
  final String myApartmentsMessage;

  // 4. حالة عمليات التعديل/الإضافة/الحذف (للمالك)
  final bool isOperationLoading; // مثل إضافة شقة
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
