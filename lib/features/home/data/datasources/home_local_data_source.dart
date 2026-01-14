import 'dart:convert';
import '../../../../core/database/cache/cache_helper.dart';
import '../../../../core/errors/exceptions.dart';
import '../models/amenity_model.dart';
import '../models/banner_model.dart';
import '../models/governorate_model.dart';

abstract class HomeLocalDataSource {
  Future<void> cacheBanners(List<BannerModel> banners);
  Future<List<BannerModel>> getLastBanners();

  Future<void> cacheGovernorates(List<GovernorateModel> governorates);
  Future<List<GovernorateModel>> getLastGovernorates();

  Future<void> cacheAmenities(List<AmenityModel> amenities);
  Future<List<AmenityModel>> getLastAmenities();
}

class HomeLocalDataSourceImpl implements HomeLocalDataSource {
  // مفاتيح الكاش
  static const String cachedBannersKey = "CACHED_BANNERS";
  static const String cachedGovernoratesKey = "CACHED_GOVERNORATES";
  static const String cachedAmenitiesKey = "CACHED_AMENITIES";

  @override
  Future<void> cacheBanners(List<BannerModel> banners) async {
    final jsonString = json.encode(banners.map((e) => e.toJson()).toList());
    await CacheHelper.saveData(key: cachedBannersKey, value: jsonString);
  }

  @override
  Future<List<BannerModel>> getLastBanners() async {
    final jsonString = CacheHelper.getData(key: cachedBannersKey);
    if (jsonString != null) {
      final List decodedJson = json.decode(jsonString);
      return decodedJson.map<BannerModel>((e) => BannerModel.fromJson(e)).toList();
    } else {
      throw const CacheException(errorMessage: "No cached banners found");
    }
  }

  @override
  Future<void> cacheGovernorates(List<GovernorateModel> governorates) async {
    final jsonString = json.encode(governorates.map((e) => e.toJson()).toList());
    await CacheHelper.saveData(key: cachedGovernoratesKey, value: jsonString);
  }

  @override
  Future<List<GovernorateModel>> getLastGovernorates() async {
    final jsonString = CacheHelper.getData(key: cachedGovernoratesKey);
    if (jsonString != null) {
      final List decodedJson = json.decode(jsonString);
      return decodedJson.map<GovernorateModel>((e) => GovernorateModel.fromJson(e)).toList();
    } else {
      throw const CacheException(errorMessage: "No cached governorates found");
    }
  }

  @override
  Future<void> cacheAmenities(List<AmenityModel> amenities) async {
    final jsonString = json.encode(amenities.map((e) => e.toJson()).toList());
    await CacheHelper.saveData(key: cachedAmenitiesKey, value: jsonString);
  }

  @override
  Future<List<AmenityModel>> getLastAmenities() async {
    final jsonString = CacheHelper.getData(key: cachedAmenitiesKey);
    if (jsonString != null) {
      final List decodedJson = json.decode(jsonString);
      return decodedJson.map<AmenityModel>((e) => AmenityModel.fromJson(e)).toList();
    } else {
      throw const CacheException(errorMessage: "No cached amenities found");
    }
  }
}
