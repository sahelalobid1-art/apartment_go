import 'package:equatable/equatable.dart';

class BannerEntity extends Equatable {
  final int id;
  final String imageUrl;
  final String? title; 
  final String? actionUrl; 

  const BannerEntity({
    required this.id,
    required this.imageUrl,
    this.title,
    this.actionUrl,
  });

  @override
  List<Object?> get props => [id, imageUrl, title, actionUrl];
}
