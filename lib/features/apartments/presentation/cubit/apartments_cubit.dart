import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/repositories/apartment_params.dart';
import '../../domain/usecases/create_apartment_usecase.dart';
import '../../domain/usecases/delete_apartment_usecase.dart';
import '../../domain/usecases/get_apartment_details_usecase.dart';
import '../../domain/usecases/get_apartments_usecase.dart';
import '../../domain/usecases/get_my_apartments_usecase.dart';
import '../../domain/usecases/update_apartment_usecase.dart';
import 'apartments_state.dart';

class ApartmentsCubit extends Cubit<ApartmentsState> {
  // UseCases
  final GetApartmentsUseCase getApartmentsUseCase;
  final GetApartmentDetailsUseCase getApartmentDetailsUseCase;
  final GetMyApartmentsUseCase getMyApartmentsUseCase;
  final CreateApartmentUseCase createApartmentUseCase;
  final UpdateApartmentUseCase updateApartmentUseCase;
  final DeleteApartmentUseCase deleteApartmentUseCase;

  ApartmentsCubit({
    required this.getApartmentsUseCase,
    required this.getApartmentDetailsUseCase,
    required this.getMyApartmentsUseCase,
    required this.createApartmentUseCase,
    required this.updateApartmentUseCase,
    required this.deleteApartmentUseCase,
  }) : super(const ApartmentsState());

  static ApartmentsCubit get(context) => BlocProvider.of(context);

  /// 1. جلب قائمة الشقق (للمستأجر)
  /// يستقبل فلاتر اختيارية (مدينة، سعر...)
  Future<void> getApartments({FilterApartmentsParams? params}) async {
    // إذا لم تمرر فلاتر، نرسل فلاتر فارغة لجلب الكل
    final filterParams = params ?? const FilterApartmentsParams();
    
    emit(state.copyWith(apartmentsState: ApartmentsRequestState.loading));

    final result = await getApartmentsUseCase(filterParams);

    result.fold(
      (failure) => emit(state.copyWith(
        apartmentsState: ApartmentsRequestState.error,
        apartmentsMessage: failure.errMessage,
      )),
      (apartments) => emit(state.copyWith(
        apartmentsState: apartments.isEmpty ? ApartmentsRequestState.empty : ApartmentsRequestState.loaded,
        apartments: apartments,
      )),
    );
  }

  /// 2. جلب تفاصيل شقة واحدة
  Future<void> getApartmentDetails(int id) async {
    emit(state.copyWith(apartmentDetailsState: ApartmentsRequestState.loading));

    final result = await getApartmentDetailsUseCase(id);

    result.fold(
      (failure) => emit(state.copyWith(
        apartmentDetailsState: ApartmentsRequestState.error,
        apartmentDetailsMessage: failure.errMessage,
      )),
      (apartment) => emit(state.copyWith(
        apartmentDetailsState: ApartmentsRequestState.loaded,
        selectedApartment: apartment,
      )),
    );
  }

  // === وظائف المالك (Owner Functions) ===

  /// 3. جلب شققي
  Future<void> getMyApartments() async {
    emit(state.copyWith(myApartmentsState: ApartmentsRequestState.loading));

    final result = await getMyApartmentsUseCase();

    result.fold(
      (failure) => emit(state.copyWith(
        myApartmentsState: ApartmentsRequestState.error,
        myApartmentsMessage: failure.errMessage,
      )),
      (apartments) => emit(state.copyWith(
        myApartmentsState: apartments.isEmpty ? ApartmentsRequestState.empty : ApartmentsRequestState.loaded,
        myApartments: apartments,
      )),
    );
  }

  /// 4. إنشاء شقة جديدة
  Future<void> createApartment(CreateApartmentParams params) async {
    emit(state.copyWith(isOperationLoading: true, isOperationSuccess: false));

    final result = await createApartmentUseCase(params);

    result.fold(
      (failure) => emit(state.copyWith(
        isOperationLoading: false,
        isOperationSuccess: false,
        operationMessage: failure.errMessage,
      )),
      (apartment) {
        // نقوم بتحديث قائمة "شققي" محلياً بإضافة الشقة الجديدة
        final updatedList = List.of(state.myApartments)..add(apartment);
        
        emit(state.copyWith(
          isOperationLoading: false,
          isOperationSuccess: true,
          myApartments: updatedList, // تحديث القائمة فوراً
          operationMessage: "تم إضافة الشقة بنجاح",
        ));
      },
    );
  }

  /// 5. حذف شقة
  Future<void> deleteApartment(int id) async {
    emit(state.copyWith(isOperationLoading: true, isOperationSuccess: false));

    final result = await deleteApartmentUseCase(id);

    result.fold(
      (failure) => emit(state.copyWith(
        isOperationLoading: false,
        isOperationSuccess: false,
        operationMessage: failure.errMessage,
      )),
      (_) {
        // حذف الشقة من القائمة المحلية فوراً
        final updatedList = List.of(state.myApartments)..removeWhere((element) => element.id == id);
        
        emit(state.copyWith(
          isOperationLoading: false,
          isOperationSuccess: true,
          myApartments: updatedList,
          operationMessage: "تم حذف الشقة بنجاح",
        ));
      },
    );
  }
}
