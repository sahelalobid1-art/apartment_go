import 'package:equatable/equatable.dart';

class OwnerEntity extends Equatable {
  final int id;
  final String name;
  final String? phone;
  final String? imageUrl;

  const OwnerEntity({
    required this.id,
    required this.name,
    this.phone,
    this.imageUrl,
  });

  @override
  List<Object?> get props => [id, name, phone, imageUrl];
}
