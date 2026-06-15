import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';

class AdwethInputField extends StatelessWidget {
  const AdwethInputField({
    required this.label,
    required this.hint,
    required this.prefixIcon,
    super.key,
    this.obscureText = false,
    this.suffix,
    this.controller,
    this.onChanged,
    this.keyboardType,
    this.errorText,
  });

  final String label;
  final String hint;
  final IconData prefixIcon;
  final bool obscureText;
  final Widget? suffix;
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final TextInputType? keyboardType;
  final String? errorText;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Padding(
          padding: EdgeInsets.only(left: 4.w, bottom: 6.h),
          child: Text(
            label, 
            style: AppTextStyles.label.copyWith(
              color: isDark ? Colors.white : AppColors.textPrimary,
            )
          ),
        ),
        TextField(
          controller: controller,
          onChanged: onChanged,
          keyboardType: keyboardType,
          obscureText: obscureText,
          // فرض لون النص المكتوب ليكون واضحاً جداً
          style: TextStyle(
            color: isDark ? Colors.white : Colors.black,
            fontSize: 16.sp,
          ),
          decoration: InputDecoration(
            hintText: hint,
            filled: true,
            // خلفية خفيفة للحقل لزيادة التباين
            fillColor: isDark ? Colors.white.withOpacity(0.1) : Colors.black.withOpacity(0.05),
            hintStyle: TextStyle(
              color: isDark ? Colors.white38 : Colors.black38,
            ),
            prefixIcon: Icon(
              prefixIcon,
              size: 20.sp,
              color: AppColors.primary,
            ),
            suffixIcon: suffix,
            errorText: errorText,
            contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide.none,
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
            ),
          ),
        ),
      ],
    );
  }
}
