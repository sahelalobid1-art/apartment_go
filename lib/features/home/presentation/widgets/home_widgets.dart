import 'package:flutter/material.dart';
import 'package:apartment_go/core/localization/app_localizations.dart';
import '../../../../core/style/app_colors.dart';
import '../../domain/entities/banner_entity.dart';
import '../../domain/entities/governorate_entity.dart';
import '../../../../core/domain/entities/amenity_entity.dart';

// === دالة مساعدة لتحويل نصوص الباك أند إلى أيقونات Flutter ===
IconData getAmenityIcon(String? iconName) {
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

// 1. شريط العنوان للقسم
class SectionHeader extends StatelessWidget {
  final String title;
  final VoidCallback? onSeeAll;

  const SectionHeader({super.key, required this.title, this.onSeeAll});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
          ),
          if (onSeeAll != null)
            TextButton(
              onPressed: onSeeAll,
              child: Text(context.tr('see_all') ?? "See All"),
            ),
        ],
      ),
    );
  }
}

// 2. بطاقة البنر
class BannerCard extends StatelessWidget {
  final BannerEntity banner;

  const BannerCard({super.key, required this.banner});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 5),
      width: MediaQuery.of(context).size.width * 0.9,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        image: DecorationImage(
          image: NetworkImage(banner.imageUrl),
          fit: BoxFit.cover,
          onError: (e, s) => const AssetImage('assets/images/placeholder.png'),
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          gradient: LinearGradient(
            begin: Alignment.bottomCenter,
            end: Alignment.topCenter,
            colors: [Colors.black.withOpacity(0.6), Colors.transparent],
          ),
        ),
        padding: const EdgeInsets.all(15),
        alignment: Alignment.bottomLeft,
        // هنا يمكنك أيضاً محاولة ترجمة عنوان البنر إذا كان ثابتاً
        child: banner.title != null
            ? Text(
                banner.title!,
                style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
              )
            : null,
      ),
    );
  }
}

// 3. بطاقة المحافظة
class GovernorateCard extends StatelessWidget {
  final GovernorateEntity governorate;

  const GovernorateCard({super.key, required this.governorate});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100,
      margin: const EdgeInsets.only(left: 15),
      child: Column(
        children: [
          Container(
            height: 80,
            width: 80,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.2), blurRadius: 5, offset: const Offset(0, 3))],
              image: DecorationImage(
                image: (governorate.imageUrl != null && governorate.imageUrl!.isNotEmpty)
                    ? NetworkImage(governorate.imageUrl!)
                    : const AssetImage('assets/images/city_placeholder.png') as ImageProvider,
                fit: BoxFit.cover,
                onError: (e, s) => const AssetImage('assets/images/city_placeholder.png'),
              ),
            ),
          ),
          const SizedBox(height: 8),
          // === التعديل هنا: محاولة الترجمة ===
          // إذا كان اسم المحافظة هو "Damascus" سيحاول البحث عنه في ملف الترجمة
          Text(
            context.tr(governorate.name) ?? governorate.name,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

// 4. بطاقة المرفق
class AmenityChip extends StatelessWidget {
  final AmenityEntity amenity;

  const AmenityChip({super.key, required this.amenity});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(left: 10),
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor, // دعم الوضع الداكن
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        children: [
          Icon(
            getAmenityIcon(amenity.iconUrl),
            size: 20,
            color: AppColors.primary,
          ),
          const SizedBox(width: 8),
          // === التعديل هنا: محاولة الترجمة ===
          Text(
            context.tr(amenity.name) ?? amenity.name,
            style: const TextStyle(fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}
