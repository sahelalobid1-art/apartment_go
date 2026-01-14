import 'dart:io';
import 'package:equatable/equatable.dart';

/// 1. باراميترات الفلترة والبحث
class FilterApartmentsParams extends Equatable {
  final String? search; // للبحث بالاسم
  final String? governorate; // المحافظة
  final String? city; // المدينة
  final double? minPrice;
  final double? maxPrice;
  final int? minBedrooms;

  const FilterApartmentsParams({
    this.search,
    this.governorate,
    this.city,
    this.minPrice,
    this.maxPrice,
    this.minBedrooms,
  });

  // تحويل البيانات إلى Map لإرسالها كـ Query Parameters لاحقاً
  Map<String, dynamic> toMap() {
    final Map<String, dynamic> data = {};
    if (search != null) data['search'] = search;
    if (governorate != null) data['governorate'] = governorate;
    if (city != null) data['city'] = city;
    if (minPrice != null) data['min_price'] = minPrice;
    if (maxPrice != null) data['max_price'] = maxPrice;
    if (minBedrooms != null) data['bedrooms'] = minBedrooms;
    return data;
  }

  @override
  List<Object?> get props => [search, governorate, city, minPrice, maxPrice, minBedrooms];
}

/// 2. باراميترات إنشاء/تعديل شقة (للمالك)
class CreateApartmentParams extends Equatable {
  final int? id; // يستخدم فقط عند التعديل (Update)
  final String title;
  final String description;
  final String governorate;
  final String city;
  final String address;
  final double pricePerNight;
  final int bedrooms;
  final int bathrooms;
  final double area;
  final int maxGuests;
  final List<String> amenities; // نرسل أسماء أو IDs المرافق
  final List<File> newImages; // الصور الجديدة المراد رفعها

  const CreateApartmentParams({
    this.id,
    required this.title,
    required this.description,
    required this.governorate,
    required this.city,
    required this.address,
    required this.pricePerNight,
    required this.bedrooms,
    required this.bathrooms,
    required this.area,
    required this.maxGuests,
    required this.amenities,
    required this.newImages,
  });

  @override
  List<Object?> get props => [
        id, title, description, governorate, city, address, 
        pricePerNight, bedrooms, bathrooms, area, maxGuests, 
        amenities, newImages
      ];
}
