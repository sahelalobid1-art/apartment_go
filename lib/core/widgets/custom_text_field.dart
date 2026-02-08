import 'package:flutter/material.dart';
import '../../../../core/style/app_colors.dart';
import 'syrian_revolution_flag.dart';

class CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final IconData? prefixIcon;
  final bool isPhone;
  final TextInputType type;
  final String? Function(String?)? validator;
  final bool isPassword;
  final Widget? suffixIcon;
  final VoidCallback? onTap;
  final int? maxLines; // إضافة maxLines

  const CustomTextField({
    super.key,
    required this.controller,
    required this.label,
    this.prefixIcon,
    this.isPhone = false,
    this.type = TextInputType.text,
    this.validator,
    this.isPassword = false,
    this.suffixIcon,
    this.onTap,
    this.maxLines = 1, // قيمة افتراضية
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: isPhone ? TextInputType.phone : type,
      obscureText: isPassword,
      validator: validator,
      onTap: onTap,
      style: Theme.of(context).textTheme.bodyMedium,
      maxLines: maxLines, // استخدام maxLines
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: isPhone 
            ? const Padding(
                padding: EdgeInsets.all(12.0),
                child: SyrianRevolutionFlag(width: 35, height: 25),
              )
            : (prefixIcon != null ? Icon(prefixIcon, color: AppColors.primary) : null),
        suffixIcon: suffixIcon,
        labelStyle: TextStyle(color: Colors.grey[600]),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.grey[300]!),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: AppColors.primary),
        ),
      ),
    );
  }
}