import '../../domain/entities/banner_entity.dart';

class BannerModel extends BannerEntity {
  const BannerModel({
    required super.id,
    required super.imageUrl,
    super.title,
    super.actionUrl,
  });

  factory BannerModel.fromJson(Map<String, dynamic> json) {
    return BannerModel(
      id: json['id'],
      // الباك أند الجديد يرسل 'image_url' كرابط كامل
      // نضع احتياطاً للتعامل مع المفاتيح القديمة إذا لزم الأمر
      imageUrl: json['image_url'] ?? json['image'] ?? "",
      title: json['title'],
      actionUrl: json['action_url'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'image_url': imageUrl,
      'title': title,
      'action_url': actionUrl,
    };
  }
}
