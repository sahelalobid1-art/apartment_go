import 'package:flutter/material.dart';
import 'package:apartment_go/core/localization/app_localizations.dart';
import 'package:apartment_go/core/domain/entities/amenity_entity.dart';
import 'package:apartment_go/features/home/domain/usecases/get_amenities_usecase.dart';

class ApartmentFormWidget extends StatefulWidget {
  final List<String> selectedAmenities;
  final ValueChanged<List<String>> onAmenitiesChanged;

  const ApartmentFormWidget({
    Key? key,
    required this.selectedAmenities,
    required this.onAmenitiesChanged,
  }) : super(key: key);

  @override
  _ApartmentFormWidgetState createState() => _ApartmentFormWidgetState();
}

class _ApartmentFormWidgetState extends State<ApartmentFormWidget> {
  List<AmenityEntity> _availableAmenities = [];

  @override
  void initState() {
    super.initState();
    // نحتاج إلى جلب المرافق المتاحة من usecase
    // لكن هنا سنستخدم قائمة افتراضية مؤقتاً
    _availableAmenities = [
      AmenityEntity(id: 1, name: 'Wi-Fi', iconUrl: 'wifi'),
      AmenityEntity(id: 2, name: 'Air Conditioning', iconUrl: 'ac_unit'),
      AmenityEntity(id: 3, name: 'Parking', iconUrl: 'local_parking'),
      AmenityEntity(id: 4, name: 'Swimming Pool', iconUrl: 'pool'),
      AmenityEntity(id: 5, name: 'Tv', iconUrl: 'tv'),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.tr('choose_amenities'),
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: _availableAmenities.map((amenity) {
            final isSelected = widget.selectedAmenities.contains(amenity.name);
            return FilterChip(
              label: Text(context.tr(amenity.name)),
              selected: isSelected,
              onSelected: (selected) {
                final List<String> updatedAmenities = List.from(widget.selectedAmenities);
                if (selected) {
                  updatedAmenities.add(amenity.name);
                } else {
                  updatedAmenities.remove(amenity.name);
                }
                widget.onAmenitiesChanged(updatedAmenities);
              },
              backgroundColor: Colors.grey[200],
              selectedColor: Colors.blue[100],
              checkmarkColor: Colors.blue,
              labelStyle: TextStyle(
                color: isSelected ? Colors.blue[800] : Colors.grey[800],
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}