import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import '../../../../core/database/api/api_consumer.dart';
import '../../../../core/database/api/end_points.dart';
import '../models/owner_apartment_model.dart';

abstract class OwnerApartmentsRemoteDataSource {
  Future<List<OwnerApartmentModel>> getMyApartments();
  Future<OwnerApartmentModel> createApartment({
    required String title,
    required String description,
    required String governorate,
    required String city,
    required String address,
    required double pricePerNight,
    required int bedrooms,
    required int bathrooms,
    required double area,
    required int maxGuests,
    required List<String> amenities,
    required List<File> images,
  });
  Future<OwnerApartmentModel> updateApartment({
    required int id,
    String? title,
    String? description,
    String? status,
    double? pricePerNight,
  });
  Future<void> deleteApartment(int id);
}

class OwnerApartmentsRemoteDataSourceImpl implements OwnerApartmentsRemoteDataSource {
  final ApiConsumer apiConsumer;

  OwnerApartmentsRemoteDataSourceImpl({required this.apiConsumer});

  @override
  Future<List<OwnerApartmentModel>> getMyApartments() async {
    final response = await apiConsumer.get(EndPoints.myApartments);
    final List<dynamic> data = response['data'] ?? [];
    return data.map((json) => OwnerApartmentModel.fromJson(Map<String, dynamic>.from(json))).toList();
  }

  @override
  Future<OwnerApartmentModel> createApartment({
    required String title,
    required String description,
    required String governorate,
    required String city,
    required String address,
    required double pricePerNight,
    required int bedrooms,
    required int bathrooms,
    required double area,
    required int maxGuests,
    required List<String> amenities,
    required List<File> images,
  }) async {
    Map<String, dynamic> formData = {
      'title': title,
      'description': description,
      'governorate': governorate,
      'city': city,
      'address': address,
      'price_per_night': pricePerNight.toString(),
      'bedrooms': bedrooms.toString(),
      'bathrooms': bathrooms.toString(),
      'area': area.toString(),
      'max_guests': maxGuests.toString(),
    };

    for (int i = 0; i < amenities.length; i++) {
      formData['amenities[$i]'] = amenities[i];
    }

    for (int i = 0; i < images.length; i++) {
      formData['images[$i]'] = await MultipartFile.fromFile(
        images[i].path,
        filename: images[i].path.split('/').last,
      );
    }

    final response = await apiConsumer.post(EndPoints.apartments, body: formData, isFormData: true);
    final apartmentJson = response['data'] ?? response['apartment'] ?? response['result'];
    return OwnerApartmentModel.fromJson(Map<String, dynamic>.from(apartmentJson));
  }

  @override
  Future<OwnerApartmentModel> updateApartment({
    required int id,
    String? title,
    String? description,
    String? status,
    double? pricePerNight,
  }) async {
    Map<String, dynamic> body = {};
    if (title != null) body['title'] = title;
    if (description != null) body['description'] = description;
    if (status != null) body['status'] = status;
    if (pricePerNight != null) body['price_per_night'] = pricePerNight.toString();

    final response = await apiConsumer.put('${EndPoints.apartments}/$id', body: body);
    return OwnerApartmentModel.fromJson(Map<String, dynamic>.from(response['data']));
  }

  @override
  Future<void> deleteApartment(int id) async {
    await apiConsumer.delete('${EndPoints.apartments}/$id');
  }
}
