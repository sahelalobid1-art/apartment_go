import 'package:equatable/equatable.dart';
import '../../../../core/domain/entities/amenity_entity.dart';
import '../../domain/entities/banner_entity.dart';
import '../../domain/entities/governorate_entity.dart';

// تحديد حالة الطلب لكل جزء من البيانات
enum RequestState { loading, loaded, error }

class HomeState extends Equatable {
  // 1. حالة التنقل (Bottom Navigation Bar)
  final int bottomNavIndex;

  // 2. بيانات البنرات وحالتها
  final List<BannerEntity> banners;
  final RequestState bannersState;
  final String bannersMessage;

  // 3. بيانات المحافظات وحالتها
  final List<GovernorateEntity> governorates;
  final RequestState governoratesState;
  final String governoratesMessage;

  // 4. بيانات المرافق وحالتها
  final List<AmenityEntity> amenities;
  final RequestState amenitiesState;
  final String amenitiesMessage;

  // 5. === (جديد) بيانات الموقع ===
  final String currentAddress;
  final RequestState addressState;

  const HomeState({
    this.bottomNavIndex = 0,
    
    this.banners = const [],
    this.bannersState = RequestState.loading,
    this.bannersMessage = '',
    
    this.governorates = const [],
    this.governoratesState = RequestState.loading,
    this.governoratesMessage = '',
    
    this.amenities = const [],
    this.amenitiesState = RequestState.loading,
    this.amenitiesMessage = '',

    // القيم الافتراضية للموقع
    this.currentAddress = "Loading...", 
    this.addressState = RequestState.loading,
  });

  // دالة CopyWith لتحديث جزء معين من الحالة مع الحفاظ على البيانات الأخرى
  HomeState copyWith({
    int? bottomNavIndex,
    
    List<BannerEntity>? banners,
    RequestState? bannersState,
    String? bannersMessage,
    
    List<GovernorateEntity>? governorates,
    RequestState? governoratesState,
    String? governoratesMessage,
    
    List<AmenityEntity>? amenities,
    RequestState? amenitiesState,
    String? amenitiesMessage,

    // New
    String? currentAddress,
    RequestState? addressState,
  }) {
    return HomeState(
      bottomNavIndex: bottomNavIndex ?? this.bottomNavIndex,
      
      banners: banners ?? this.banners,
      bannersState: bannersState ?? this.bannersState,
      bannersMessage: bannersMessage ?? this.bannersMessage,
      
      governorates: governorates ?? this.governorates,
      governoratesState: governoratesState ?? this.governoratesState,
      governoratesMessage: governoratesMessage ?? this.governoratesMessage,
      
      amenities: amenities ?? this.amenities,
      amenitiesState: amenitiesState ?? this.amenitiesState,
      amenitiesMessage: amenitiesMessage ?? this.amenitiesMessage,

      // New
      currentAddress: currentAddress ?? this.currentAddress,
      addressState: addressState ?? this.addressState,
    );
  }

  @override
  List<Object> get props => [
        bottomNavIndex,
        banners,
        bannersState,
        bannersMessage,
        governorates,
        governoratesState,
        governoratesMessage,
        amenities,
        amenitiesState,
        amenitiesMessage,
        currentAddress,
        addressState,
      ];
}
