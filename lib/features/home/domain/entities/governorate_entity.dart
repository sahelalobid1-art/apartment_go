import 'package:equatable/equatable.dart';

class GovernorateEntity extends Equatable {
  final int id;
  final String name;
  final String? imageUrl; // صورة رمزية للمحافظة (مثل قلعة حلب، الأمويين..)

  const GovernorateEntity({
    required this.id,
    required this.name,
    this.imageUrl,
  });

  @override
  List<Object?> get props => [id, name, imageUrl];
}
