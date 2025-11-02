import 'package:bmiapp/core/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

abstract class AppTextStyle{
  static final TextStyle bold24White = GoogleFonts.dmSans(
      fontSize:24,
      fontWeight:FontWeight.bold ,
      color: AppColors.whiteColor
  );
  static final TextStyle bold20White = GoogleFonts.dmSans(
      fontSize:20,
      fontWeight:FontWeight.bold ,
      color: AppColors.whiteColor
  );
  static final TextStyle bold35White = GoogleFonts.dmSans(
      fontSize:35,
      fontWeight:FontWeight.bold ,
      color: AppColors.whiteColor
  );
  static final TextStyle bold22White = GoogleFonts.dmSans(
      fontSize:22,
      fontWeight:FontWeight.bold ,
      color: AppColors.whiteColor
  );
  static final TextStyle medium24White = GoogleFonts.dmSans(
      fontSize:24,
      fontWeight:FontWeight.w500 ,
      color: AppColors.whiteColor
  );
  static final TextStyle medium18White = GoogleFonts.dmSans(
      fontSize:18,
      fontWeight:FontWeight.w500 ,
      color: AppColors.whiteColor
  );
  static final TextStyle regular16White = GoogleFonts.dmSans(
      fontSize:16,
      fontWeight:FontWeight.w400 ,
      color: AppColors.whiteColor
  );
  static final TextStyle semiBoldWhite = GoogleFonts.dmSans(
      fontSize:18,
      fontWeight:FontWeight.w600 ,
      color: AppColors.whiteColor
  );
  static final TextStyle medium16 = GoogleFonts.dmSans(
      fontSize:16,
      fontWeight:FontWeight.w500 ,
      color: AppColors.headerTextFieldColor
  );

}