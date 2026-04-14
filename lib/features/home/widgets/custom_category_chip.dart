import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/app_themes/app_style.dart';


class CustomCategoryChip extends StatelessWidget {
  final String label;
  final bool isSelected;

  const CustomCategoryChip({
    super.key,
    required this.label,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xFFE9EEFA) : Colors.white,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Text(
        label,
        style: AppTextStyles.button.copyWith(
          fontSize: 14.sp,
        ),
      ),
    );
  }
}