import 'package:bmiapp/core/utils/app_assets.dart';
import 'package:bmiapp/core/utils/app_colors.dart';
import 'package:bmiapp/core/utils/app_text_style.dart';
import 'package:flutter/material.dart';
import 'package:bmiapp/screens/operation_screen.dart';

const Color purpleAccent = Color(0xFF6C5CE7);
const Color purpleLight = Color(0xFFDCD8FF);
const Color bg = Color(0xFFF2F7FB);

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      body: Padding(
        padding: EdgeInsetsGeometry.symmetric(horizontal: 10),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Center(child: AppImages.homeScreenImage),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 45),
                alignment: Alignment.bottomCenter,
                height: MediaQuery.of(context).size.height * .45,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.containerColor,
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Column(
                  spacing: 8,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      "Know Your Body Better ,\nGet Your BMI Score in Less Than a Minute!",
                      style: AppTextStyle.bold24White,
                      textAlign: TextAlign.start,
                    ),
                    const SizedBox(height: 20),

                    const Text(
                      "It takes just 30 seconds - and your health is worth it ",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Container(
                      height: 1.5,
                      width: 200,
                      color: Colors.white.withOpacity(0.8),
                    ),

                    const SizedBox(height: 25),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.lavenderColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 60,
                          vertical: 14,
                        ),
                      ),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => OperationScreen(),
                          ),
                        );
                      },
                      child: const Text(
                        "Get Start",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ], // end children of parent Column
          ),
        ),
      ),
    );
  } // end build
}