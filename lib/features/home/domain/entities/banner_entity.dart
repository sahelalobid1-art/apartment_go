import 'package:equatable/equatable.dart';

class BannerEntity extends Equatable {
  final int id;
  final String imageUrl;
  final String? title; // عنوان توضيحي (اختياري)
  final String? actionUrl; // رابط أو ID لتوجيه المستخدم عند الضغط (اختياري)

  const BannerEntity({
    required this.id,
    required this.imageUrl,
    this.title,
    this.actionUrl,
  });

  @override
  List<Object?> get props => [id, imageUrl, title, actionUrl];
}
