import 'package:bmiapp/core/utils/app_text_style.dart';
import 'package:flutter/material.dart';
import '../core/utils/app_colors.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 47),
          child: Column(
            children: [
              Container(
                height: height*.35,
                width: width*.89,
                decoration: BoxDecoration(
                    color: AppColors.lavenderColor,
                    borderRadius: BorderRadius.all(Radius.circular(20))
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 43),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Samy Call",style: AppTextStyle.bold22White),
                            Text("A 23 years old male.",style: AppTextStyle.regular16White),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 10,),
              Container(
                height: height*.35,
                width: width*.89,
                decoration: BoxDecoration(
                    color: AppColors.lavenderColor,
                    borderRadius: BorderRadius.all(Radius.circular(20))
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 43),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Samy Call",style: AppTextStyle.bold22White),
                            Text("A 23 years old male.",style: AppTextStyle.regular16White),

                          ],
                        ),
                      )
                    ],
                  ),
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }
}
