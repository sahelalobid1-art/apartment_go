import 'package:equatable/equatable.dart';

class AmenityEntity extends Equatable {
  final int id;
  final String name;
  final String? iconUrl; // رابط الأيقونة (SVG أو PNG) من السيرفر

  const AmenityEntity({
    required this.id,
    required this.name,
    this.iconUrl,
  });

  @override
  List<Object?> get props => [id, name, iconUrl];
}
