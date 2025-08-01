import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'colors.dart';

class AppTextStyle {
  static final black20Medium500 = GoogleFonts.overpass(
    fontSize: 20,
    fontWeight: FontWeight.w500,
    color: AppColors.textBlack,
  );
  static final black16Medium500 = GoogleFonts.overpass(
    fontSize: 16,
    fontWeight: FontWeight.w500,
    color: AppColors.textBlack,
  );
  static final grey14Medium500 = GoogleFonts.overpass(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: AppColors.textGrey,
  );
  static final purple14Medium500 = GoogleFonts.overpass(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: AppColors.mainPurple,
  );
}