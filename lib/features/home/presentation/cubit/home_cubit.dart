import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:apartment_go/core/location/location_helper.dart'; 
import '../../domain/usecases/get_amenities_usecase.dart';
import '../../domain/usecases/get_banners_usecase.dart';
import '../../domain/usecases/get_governorates_usecase.dart';
import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final GetBannersUseCase getBannersUseCase;
  final GetGovernoratesUseCase getGovernoratesUseCase;
  final GetAmenitiesUseCase getAmenitiesUseCase;

  HomeCubit({
    required this.getBannersUseCase,
    required this.getGovernoratesUseCase,
    required this.getAmenitiesUseCase,
  }) : super(const HomeState());

  static HomeCubit get(context) => BlocProvider.of(context);

  /// دالة لتغيير التبويب في BottomNavigationBar
  void changeBottomNavIndex(int index) {
    emit(state.copyWith(bottomNavIndex: index));
  }

  /// دالة استدعاء البيانات عند فتح التطبيق
  /// قمنا بتعديلها لتستقبل كود اللغة لجلب الموقع بشكل صحيح
  void initHomeData(String langCode) {
    getBanners();
    getGovernorates();
    getAmenities();
    getUserLocation(langCode);
  }

  /// === (جديد) جلب موقع المستخدم ===
  Future<void> getUserLocation(String langCode) async {
    emit(state.copyWith(addressState: RequestState.loading));
    try {
      final address = await LocationHelper.getCurrentAddress(langCode: langCode);
      
      if (address.isNotEmpty) {
        emit(state.copyWith(
          currentAddress: address,
          addressState: RequestState.loaded,
        ));
      } else {
        // عنوان افتراضي في حال الفشل أو عدم السماح بالصلاحيات
        emit(state.copyWith(
          currentAddress: langCode == 'ar' ? "دمشق، سوريا" : "Damascus, Syria",
          addressState: RequestState.error,
        ));
      }
    } catch (e) {
      emit(state.copyWith(
        currentAddress: langCode == 'ar' ? "دمشق، سوريا" : "Damascus, Syria",
        addressState: RequestState.error,
      ));
    }
  }

  /// جلب البنرات
  Future<void> getBanners() async {
    emit(state.copyWith(bannersState: RequestState.loading));
    final result = await getBannersUseCase();
    result.fold(
      (failure) => emit(state.copyWith(
        bannersState: RequestState.error,
        bannersMessage: failure.errMessage,
      )),
      (banners) => emit(state.copyWith(
        bannersState: RequestState.loaded,
        banners: banners,
      )),
    );
  }

  /// جلب المحافظات
  Future<void> getGovernorates() async {
    emit(state.copyWith(governoratesState: RequestState.loading));
    final result = await getGovernoratesUseCase();
    result.fold(
      (failure) => emit(state.copyWith(
        governoratesState: RequestState.error,
        governoratesMessage: failure.errMessage,
      )),
      (governorates) => emit(state.copyWith(
        governoratesState: RequestState.loaded,
        governorates: governorates,
      )),
    );
  }

  /// جلب المرافق
  Future<void> getAmenities() async {
    emit(state.copyWith(amenitiesState: RequestState.loading));
    final result = await getAmenitiesUseCase();
    result.fold(
      (failure) => emit(state.copyWith(
        amenitiesState: RequestState.error,
        amenitiesMessage: failure.errMessage,
      )),
      (amenities) => emit(state.copyWith(
        amenitiesState: RequestState.loaded,
        amenities: amenities,
      )),
    );
  }
}
