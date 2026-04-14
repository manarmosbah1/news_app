import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_color.dart';

class AppTextStyles {

  /// Top Header
  static TextStyle header = GoogleFonts.inter(
    fontWeight: FontWeight.w600,
    fontSize: 32,
    height: 40 / 32,
    color: AppColors.primaryText,
  );

  /// Button Text
  static TextStyle button = GoogleFonts.inter(
    fontWeight: FontWeight.w600,
    fontSize: 14,
    height: 20 / 14,
    color: AppColors.primaryText,
  );

  /// Article Title
  static TextStyle articleTitle = GoogleFonts.inter(
    fontWeight: FontWeight.w600,
    fontSize: 18,
    height: 24 / 18,
    color: AppColors.primaryText,
  );

  /// Author
  static TextStyle author = GoogleFonts.inter(
    fontWeight: FontWeight.w400,
    fontSize: 12,
    height: 18 / 12,
    color: AppColors.secondaryText,
  );

  /// Section Title
  static TextStyle sectionTitle = GoogleFonts.inter(
    fontWeight: FontWeight.w600,
    fontSize: 18,
    height: 24 / 18,
    color: AppColors.primaryText,
  );

  /// Body (Merriweather)
  static TextStyle body = GoogleFonts.merriweather(
    fontWeight: FontWeight.w400,
    fontSize: 16,
    height: 30 / 16,
    color: AppColors.primaryText,
  );

  /// Paragraph (Schibsted Grotesk)
  static TextStyle paragraph = GoogleFonts.schibstedGrotesk(
    fontWeight: FontWeight.w400,
    fontSize: 17,
    height: 1.4,
    color: AppColors.primaryText,
  );

  /// TextField
  static TextStyle textField = GoogleFonts.schibstedGrotesk(
    fontWeight: FontWeight.w500,
    fontSize: 14,
    height: 26 / 14,
    color: AppColors.primary,
  );
}