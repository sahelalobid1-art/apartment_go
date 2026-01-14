import 'package:flutter/material.dart';
import 'package:apartment_go/core/localization/app_localizations.dart';
import '../../../../core/style/app_colors.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../domain/entities/apartment_entity.dart';

class ApartmentDetailsScreen extends StatelessWidget {
  final ApartmentEntity apartment;

  const ApartmentDetailsScreen({super.key, required this.apartment});

  // ننسخ دالة الأيقونات هنا أيضاً أو نستوردها من home_widgets إذا كانت عامة
  // للأمان سأضعها هنا أيضاً
  IconData _getAmenityIcon(String? iconName) {
    if (iconName == null) return Icons.check_circle_outline;
    final String name = iconName.toLowerCase();
    if (name.contains('wifi')) return Icons.wifi;
    if (name.contains('pool') || name.contains('swimming')) return Icons.pool;
    if (name.contains('parking')) return Icons.local_parking;
    if (name.contains('snowflake') || name.contains('air')) return Icons.ac_unit;
    if (name.contains('tv')) return Icons.tv;
    if (name.contains('soccer') || name.contains('football')) return Icons.sports_soccer;
    if (name.contains('basketball')) return Icons.sports_basketball;
    if (name.contains('tennis')) return Icons.sports_tennis;
    if (name.contains('kitchen')) return Icons.kitchen;
    if (name.contains('bed')) return Icons.bed;
    return Icons.check_circle_outline;
  }

  @override
  Widget build(BuildContext context) {
    // استخدام الثيم للألوان
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cardColor = Theme.of(context).cardColor;
    final textColor = Theme.of(context).textTheme.bodyLarge?.color;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // 1. App Bar with Image Slider
          SliverAppBar(
            expandedHeight: 300,
            pinned: true,
            backgroundColor: AppColors.primary,
            flexibleSpace: FlexibleSpaceBar(
              background: PageView.builder(
                itemCount: apartment.images.length,
                itemBuilder: (context, index) {
                  return Image.network(
                    apartment.images[index],
                    fit: BoxFit.cover,
                    errorBuilder: (c, e, s) => Container(color: Colors.grey),
                  );
                },
              ),
            ),
            actions: [
               Container(
                 margin: const EdgeInsets.all(8),
                 decoration: BoxDecoration(color: cardColor, shape: BoxShape.circle),
                 child: IconButton(
                   icon: Icon(
                     apartment.isFavorite ? Icons.favorite : Icons.favorite_border,
                     color: apartment.isFavorite ? Colors.red : Colors.grey,
                   ),
                   onPressed: () {},
                 ),
               ),
            ],
          ),

          // 2. Content
          SliverToBoxAdapter(
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: cardColor, // لون البطاقة حسب الثيم
                borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title & Price
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          apartment.title,
                          style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
                        ),
                      ),
                      Text(
                        "\$${apartment.pricePerNight}",
                        style: const TextStyle(
                            fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.primary),
                      ),
                    ],
                  ),
                  const SizedBox(height: 5),
                  Text(apartment.location, style: const TextStyle(color: Colors.grey)),
                  
                  const SizedBox(height: 20),
                  const Divider(),
                  const SizedBox(height: 20),

                  // Owner Info
                  if (apartment.owner != null)
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 25,
                          backgroundImage: apartment.owner!.imageUrl != null 
                              ? NetworkImage(apartment.owner!.imageUrl!) 
                              : null,
                          child: apartment.owner!.imageUrl == null ? const Icon(Icons.person) : null,
                        ),
                        const SizedBox(width: 15),
                        
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                apartment.owner!.name,
                                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: textColor),
                                maxLines: 1, 
                                overflow: TextOverflow.ellipsis,
                              ),
                              // ترجمة كلمة Owner
                              Text(context.tr('owner') ?? "Owner", style: const TextStyle(color: Colors.grey, fontSize: 12)),
                            ],
                          ),
                        ),
                        
                        IconButton(
                          onPressed: () {}, 
                          icon: const Icon(Icons.message, color: AppColors.primary),
                          style: IconButton.styleFrom(backgroundColor: AppColors.primary.withOpacity(0.1)),
                        ),
                        IconButton(
                          onPressed: () {}, 
                          icon: const Icon(Icons.phone, color: AppColors.primary),
                           style: IconButton.styleFrom(backgroundColor: AppColors.primary.withOpacity(0.1)),
                        ),
                      ],
                    ),
                  
                  const SizedBox(height: 20),
                  
                  // Description
                  // ترجمة كلمة Description
                  Text(context.tr('description') ?? "Description", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: textColor)),
                  const SizedBox(height: 10),
                  Text(
                    apartment.description,
                    style: TextStyle(color: isDark ? Colors.grey[300] : Colors.grey[700], height: 1.5),
                  ),

                  const SizedBox(height: 20),

                  // Amenities
                  // ترجمة كلمة Amenities
                  Text(context.tr('amenities') ?? "Amenities", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: textColor)),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: apartment.amenities.map((amenity) => Chip(
                      // محاولة ترجمة اسم المرفق
                      label: Text(context.tr(amenity.name) ?? amenity.name),
                      // استخدام الأيقونة بدلاً من الصورة
                      avatar: Icon(_getAmenityIcon(amenity.iconUrl), size: 18, color: AppColors.primary),
                      backgroundColor: isDark ? Colors.grey[800] : Colors.grey[100],
                      labelStyle: TextStyle(color: isDark ? Colors.white : Colors.black),
                    )).toList(),
                  ),
                  
                   const SizedBox(height: 100), 
                ],
              ),
            ),
          ),
        ],
      ),
      
      // Book Button
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: cardColor, // دعم الوضع الداكن
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, -5))],
        ),
        child: CustomButton(
          text: context.tr('book_now') ?? "Book Now",
          onPressed: () {
              // Navigate to Booking Screen
          },
        ),
      ),
    );
  }
}
