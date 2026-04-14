import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/app_themes/app_color.dart';
import '../../../core/app_themes/app_style.dart';

class CustomSearchField extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback? onClear;
  final Function(String)? onSubmitted;

  const CustomSearchField({
    super.key,
    required this.controller,
    this.onClear,
    this.onSubmitted,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48.h,
      decoration: BoxDecoration(
        color: AppColors.textFieldBackground,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.appBarColor),
      ),
      child: TextField(
        controller: controller,
        style: AppTextStyles.textField.copyWith(color: Colors.black),
        textInputAction: TextInputAction.search,
        onSubmitted: onSubmitted,
        decoration: InputDecoration(
          hintText: "Explore",
          hintStyle: AppTextStyles.textField.copyWith(color: Colors.grey),
          prefixIcon: Icon(Icons.search, size: 20.sp, color: Colors.grey),
          suffixIcon: controller.text.isNotEmpty
              ? IconButton(
            icon: Icon(Icons.cancel, size: 20.sp, color: Colors.grey),
            onPressed: onClear,
          )
              : null,
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(vertical: 10.h),
        ),
      ),
    );
  }
}