import 'package:bmiapp/core/models/bmi_model.dart';
import 'package:bmiapp/core/utils/app_colors.dart';
import 'package:bmiapp/core/utils/app_routes.dart';
import 'package:bmiapp/core/widgets/custom_elevated_button.dart';
import 'package:bmiapp/core/widgets/first_card.dart';
import 'package:bmiapp/core/widgets/second_card.dart';
import 'package:flutter/material.dart';


class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    BmiModel model = ModalRoute.of(context)?.settings.arguments as BmiModel;
    return  SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.backGroundColor,
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 26),
            child: Column(
              spacing: 20,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                 FirstCard(name: model.name,birthDate: model.birthDate,bmi: model.calculateBmi(),height: model.height,gender: model.gender,weight:model.weight),
                 SecondCard(category:model.getBmiCategory(),message: model.categoryMessage, )
  ,
                CustomElevatedButton(text: "Calculate BMI Again",onPress:(){
                  Navigator.popAndPushNamed(context, AppRoutes.operationScreen);
                },
                )
              ],
            ),
          ),
        ),
      ),
    );

  }
}