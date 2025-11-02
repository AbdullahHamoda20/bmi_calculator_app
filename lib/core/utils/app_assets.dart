import 'package:bmiapp/core/utils/app_colors.dart';
import 'package:flutter_svg/flutter_svg.dart';

 abstract class AppImages{
   static SvgPicture homeScreenImage =SvgPicture.asset("assets/images/homeScreenImage.svg");
   static SvgPicture maleImage =SvgPicture.asset("assets/images/male.svg");
   static SvgPicture femaleImage =SvgPicture.asset("assets/images/female.svg");
   static SvgPicture skelatonImage =SvgPicture.asset("assets/images/skelaton.svg",theme: const SvgTheme(currentColor: AppColors.skelatonColor),);
}