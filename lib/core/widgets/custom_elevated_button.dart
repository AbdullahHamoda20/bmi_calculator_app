import 'package:flutter/material.dart';

import '../utils/app_colors.dart';
import '../utils/app_text_style.dart';

class CustomElevatedButton extends StatelessWidget {
   CustomElevatedButton({super.key,required this.text,required this.onPress});
  String text;
  Function onPress ;
  @override
  Widget build(BuildContext context) {
    return  ElevatedButton(
      style: ElevatedButton.styleFrom(
        foregroundColor: AppColors.whiteColor,
        backgroundColor: AppColors.lavenderColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        padding: const EdgeInsets.symmetric(vertical: 12),
      ),
      onPressed: () {
        onPress();
      },
      child: Text(
        text,
        style: AppTextStyle.semiBoldWhite,
      ),
    );
  }
}
