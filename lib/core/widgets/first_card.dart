import 'package:flutter/material.dart';
import '../utils/app_assets.dart';
import '../utils/app_colors.dart';
import '../utils/app_text_style.dart';

class FirstCard extends StatelessWidget {
  String name;
  String birthDate;
  String gender;
  double height;
  double weight;
  double bmi;
  FirstCard({super.key,required this.name ,required this.birthDate,required this.bmi, required this.height,required this.weight,required this.gender});
  @override
  Widget build(BuildContext context) {
    int year = int.parse(birthDate);

    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return  Container(
      height:height*.38,
      width: width*.89,
      padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 40),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: AppColors.containerColor,
      ),
      child:
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            flex: 2,
            child:Column(
               spacing: 10,
               crossAxisAlignment: CrossAxisAlignment.start,
               children: [
                 Text(name,style: AppTextStyle.bold22White,maxLines: 1,overflow: TextOverflow.ellipsis,),
                 Text("A ${2025-year} years old $gender.",style: AppTextStyle.regular16White.copyWith(fontSize: 15),),
                 Center(
                   child: Column(
                   children: [
                     Text("${bmi.toStringAsFixed(1)}",style: AppTextStyle.bold35White,maxLines: 1,overflow: TextOverflow.ellipsis,),
                     Text("BMI Calc",style: AppTextStyle.bold22White.copyWith(fontSize: 18)),
                   ],
                 ),
                 ),
                 Row(
                   spacing: 10,
                   children: [
                     Expanded(
                       child:Column(
                       spacing: 5
                       ,children: [
                       Text("${this.height} cm",style: AppTextStyle.bold20White),
                       Text("Height",style: AppTextStyle.bold22White.copyWith(fontSize: 15)),
                     ],
                     ),
                     ),
                     Container(
                       width: 2,
                       height: 40,
                       color: Colors.white.withOpacity(0.7),
                     ),
                     Expanded(
                       child:
                       Column(
                       spacing: 5,
                       children: [
                         Text("$weight kg",style: AppTextStyle.bold20White),
                         Text("Weight",style: AppTextStyle.bold22White.copyWith(fontSize: 15)),
                       ],
                     ),
                     )
                   ],
                 ),
               ],
          ) ,
          ),
          Expanded(flex:1,child: AppImages.skelatonImage)
        ],
      )
    );
  }
}

