import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

class AppTextStyles {
  static TextStyle titleStyle = GoogleFonts.poppins(
    fontSize: 18.sp,
    fontWeight: FontWeight.w700,
    color: AppColors.white,
  );

  static TextStyle white14SemiBold = GoogleFonts.poppins(
    fontSize: 14.sp,
    fontWeight: FontWeight.w500,
    color: AppColors.white,
  );

  static TextStyle blue16Medium = GoogleFonts.roboto(
    fontSize: 12.sp,
    fontWeight: FontWeight.w500,
    color: AppColors.blue,
  );
  static TextStyle grey12Medium = GoogleFonts.roboto(
    fontSize: 12.sp,
    fontWeight: FontWeight.w500,
    color: AppColors.grey,
  );
}
