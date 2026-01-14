import '../../../../core/database/api/api_consumer.dart';
import '../../../../core/database/api/end_points.dart';
import '../models/amenity_model.dart';
import '../models/banner_model.dart';
import '../models/governorate_model.dart';

abstract class HomeRemoteDataSource {
  Future<List<BannerModel>> getBanners();
  Future<List<GovernorateModel>> getGovernorates();
  Future<List<AmenityModel>> getAmenities();
}

class HomeRemoteDataSourceImpl implements HomeRemoteDataSource {
  final ApiConsumer apiConsumer;

  HomeRemoteDataSourceImpl({required this.apiConsumer});

  @override
  Future<List<BannerModel>> getBanners() async {
    final response = await apiConsumer.get(EndPoints.banners);
    // مع استخدام API Resources، البيانات تأتي داخل 'data' دائماً
    final List data = response['data']; 

    return List<BannerModel>.from(
      data.map((e) => BannerModel.fromJson(e)),
    );
  }

  @override
  Future<List<GovernorateModel>> getGovernorates() async {
    final response = await apiConsumer.get(EndPoints.governorates);
    final List data = response['data'];

    return List<GovernorateModel>.from(
      data.map((e) => GovernorateModel.fromJson(e)),
    );
  }

  @override
  Future<List<AmenityModel>> getAmenities() async {
    final response = await apiConsumer.get(EndPoints.amenities);
    final List data = response['data'];

    return List<AmenityModel>.from(
      data.map((e) => AmenityModel.fromJson(e)),
    );
  }
}
