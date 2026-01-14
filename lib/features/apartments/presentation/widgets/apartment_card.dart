import 'package:flutter/material.dart';
import 'package:apartment_go/core/localization/app_localizations.dart'; // تأكد من استيراد ملف الترجمة
import '../../../../core/style/app_colors.dart';
import '../../domain/entities/apartment_entity.dart';
import '../screens/apartment_details_screen.dart';

class ApartmentCard extends StatelessWidget {
  final ApartmentEntity apartment;

  const ApartmentCard({super.key, required this.apartment});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ApartmentDetailsScreen(apartment: apartment),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 20),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.15),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start, // هذا يضمن المحاذاة يمين في العربية ويسار في الإنجليزية
          children: [
            // 1. صورة الشقة
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
                  child: SizedBox(
                    height: 180,
                    width: double.infinity,
                    child: Image.network(
                      apartment.images.isNotEmpty ? apartment.images.first : '',
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) =>
                          Container(color: Colors.grey[200], child: const Icon(Icons.image_not_supported, color: Colors.grey)),
                    ),
                  ),
                ),
                
                // زر المفضلة
                PositionedDirectional(
                  top: 10,
                  end: 10, 
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(color: Theme.of(context).cardColor, shape: BoxShape.circle),
                    child: Icon(
                      apartment.isFavorite ? Icons.favorite : Icons.favorite_border,
                      color: apartment.isFavorite ? Colors.red : Colors.grey,
                      size: 20,
                    ),
                  ),
                ),
                
                // السعر
                PositionedDirectional(
                  bottom: 10,
                  start: 10,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withOpacity(0.9),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    // تم تعريب كلمة night والعملة
                    child: Text(
                      "\$${apartment.pricePerNight.toStringAsFixed(0)} / ${context.tr('night')}",
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12),
                    ),
                  ),
                ),
              ],
            ),

            // 2. التفاصيل النصية
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          apartment.title,
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Row(
                        children: [
                          const Icon(Icons.star, color: AppColors.secondary, size: 16),
                          const SizedBox(width: 4),
                          Text(
                            apartment.rating.toString(),
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 5),
                  Row(
                    children: [
                      const Icon(Icons.location_on_outlined, color: Colors.grey, size: 16),
                      const SizedBox(width: 4),
                      Text(
                        apartment.location,
                        style: const TextStyle(color: Colors.grey, fontSize: 13),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  
                  // المميزات المختصرة (تم تعريب النصوص هنا)
                  Row(
                    children: [
                      _buildInfoBadge(context, Icons.bed_outlined, "${apartment.bedrooms} ${context.tr('beds')}"),
                      const SizedBox(width: 15),
                      _buildInfoBadge(context, Icons.bathtub_outlined, "${apartment.bathrooms} ${context.tr('baths')}"),
                      const SizedBox(width: 15),
                      _buildInfoBadge(context, Icons.square_foot, "${apartment.area} ${context.tr('m2')}"),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // تم تمرير Context هنا للترجمة إن لزم الأمر مستقبلاً
  Widget _buildInfoBadge(BuildContext context, IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 16, color: Colors.grey[600]),
        const SizedBox(width: 5),
        Text(text, style: TextStyle(color: Colors.grey[600], fontSize: 12)),
      ],
    );
  }
}
