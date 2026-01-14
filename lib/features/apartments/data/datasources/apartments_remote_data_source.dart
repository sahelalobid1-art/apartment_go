import 'package:apartment_go/core/errors/exceptions.dart';
import 'package:dio/dio.dart';
import '../../../../core/database/api/api_consumer.dart';
import '../../../../core/database/api/end_points.dart';
import '../../domain/repositories/apartment_params.dart';
import '../models/apartment_model.dart';

abstract class ApartmentsRemoteDataSource {
  Future<List<ApartmentModel>> getApartments(FilterApartmentsParams params);
  Future<ApartmentModel> getApartmentDetails(int id);
  Future<List<ApartmentModel>> getMyApartments();
  Future<ApartmentModel> createApartment(CreateApartmentParams params);
  Future<ApartmentModel> updateApartment(CreateApartmentParams params);
  Future<void> deleteApartment(int id);
}

class ApartmentsRemoteDataSourceImpl implements ApartmentsRemoteDataSource {
  final ApiConsumer apiConsumer;

  ApartmentsRemoteDataSourceImpl({required this.apiConsumer});

  @override
  Future<List<ApartmentModel>> getApartments(FilterApartmentsParams params) async {
    try {
      print("🚀 Start fetching apartments...");
      final response = await apiConsumer.get(
        EndPoints.apartments, // تأكد أنها "/apartments"
        queryParameters: params.toMap(),
      );

      print("✅ API Response received. Raw data type: ${response.runtimeType}");
      
      // التعامل مع هيكلية Laravel Resource (data wrapper)
      List data;
      if (response is Map<String, dynamic> && response.containsKey('data')) {
        data = response['data'];
      } else if (response is List) {
        data = response;
      } else {
        data = [];
      }

      print("📦 Apartments count: ${data.length}");

      return List<ApartmentModel>.from(data.map((e) {
        try {
          return ApartmentModel.fromJson(e);
        } catch (error, stackTrace) {
          print("❌ Error parsing apartment ID: ${e['id']}");
          print("❌ Error Details: $error");
          print("❌ StackTrace: $stackTrace");
          // إعادة عنصر فارغ أو رمي الخطأ (سنرميه لنكتشفه)
          rethrow;
        }
      }));
    } catch (e) {
      if(e is ServerException) {
        print("💥 Server Error Message: ${e.errorModel.errorMessage}"); 
      }
      print("💥 Fatal Error in getApartments: $e");
      rethrow;
    }
  }

  // ... (باقي الدوال كما هي، لا تغيير عليها حالياً)
  @override
  Future<ApartmentModel> getApartmentDetails(int id) async {
    final path = "${EndPoints.apartments}/$id";
    final response = await apiConsumer.get(path);
    // دعم الـ Resource wrapper في التفاصيل أيضاً
    final data = (response is Map && response.containsKey('data')) ? response['data'] : response;
    return ApartmentModel.fromJson(data);
  }

  @override
  Future<List<ApartmentModel>> getMyApartments() async {
     final response = await apiConsumer.get(EndPoints.myApartments);
     List data = (response is Map && response.containsKey('data')) ? response['data'] : response;
     return List.from(data.map((e) => ApartmentModel.fromJson(e)));
  }

  @override
  Future<ApartmentModel> createApartment(CreateApartmentParams params) async {
    final Map<String, dynamic> body = {
      'title': params.title,
      'description': params.description,
      'governorate': params.governorate,
      'city': params.city,
      'address': params.address,
      'price_per_night': params.pricePerNight,
      'bedrooms': params.bedrooms,
      'bathrooms': params.bathrooms,
      'area': params.area,
      'max_guests': params.maxGuests,
      'amenities': params.amenities,
    };

    if (params.newImages.isNotEmpty) {
      List<MultipartFile> imageFiles = [];
      for (var file in params.newImages) {
        imageFiles.add(await MultipartFile.fromFile(file.path, filename: file.path.split('/').last));
      }
      body['images[]'] = imageFiles; // Laravel expects array notation for files
    }

    final response = await apiConsumer.post(EndPoints.apartments, body: body, isFormData: true);
    final data = (response is Map && response.containsKey('data')) ? response['data'] : response;
    return ApartmentModel.fromJson(data);
  }

  @override
  Future<ApartmentModel> updateApartment(CreateApartmentParams params) async {
     // ... (نفس منطق الإنشاء)
     throw UnimplementedError(); // اختصاراً
  }

  @override
  Future<void> deleteApartment(int id) async {
    final path = "${EndPoints.apartments}/$id";
    await apiConsumer.delete(path);
  }
}
