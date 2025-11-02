import 'package:flutter/material.dart';
import 'package:bmiapp/core/utils/app_colors.dart';
import 'package:bmiapp/core/utils/app_assets.dart';
import 'package:bmiapp/core/utils/app_routes.dart';
import 'package:bmiapp/core/utils/app_text_style.dart';
import 'package:bmiapp/core/models/bmi_model.dart';

class UserBmiModel extends BmiModel {
  UserBmiModel({
    required super.name,
    required super.birthDate,
    required super.gender,
    required super.height,
    required super.weight,
    required super.bmi,
  });
}

class OperationScreen extends StatefulWidget {
  const OperationScreen({super.key});

  @override
  State<OperationScreen> createState() => _OperationScreenState();
}

class _OperationScreenState extends State<OperationScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController birthController = TextEditingController();

  double height = 150;
  double weight = 50;
  String gender = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                const SizedBox(height: 5),
                Text(
                  "BMI",
                  style: AppTextStyle.bold24White.copyWith(
                    color: AppColors.greenColor,
                    letterSpacing: 2,
                  ),
                ),
                const SizedBox(height: 27),

                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Name",
                    style: AppTextStyle.medium16.copyWith(
                      color: AppColors.lavenderColor,
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                _buildTextField(nameController, "",TextInputType.name),

                const SizedBox(height: 16),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Birth Date",
                    style: AppTextStyle.medium16.copyWith(
                      color: AppColors.lavenderColor,
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                _buildTextField(birthController, "",TextInputType.datetime),

                const SizedBox(height: 20),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Choose Gender",
                    style: AppTextStyle.medium16.copyWith(
                      color: AppColors.lavenderColor,
                    ),
                  ),
                ),
                const SizedBox(height: 10),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildGenderOption("Male", AppImages.maleImage),
                    _buildGenderOption("Female", AppImages.femaleImage),
                  ],
                ),

                const SizedBox(height: 20),

                // Height
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Your Height (cm)",
                    style: AppTextStyle.medium16.copyWith(
                      color: AppColors.lavenderColor,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                _buildIncrementRow(
                  value: height,
                  onAdd: () => setState(() => height++),
                  onRemove: () {
                    if (height > 50) setState(() => height--);
                  },
                ),

                const SizedBox(height: 20),

                // Weight
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Your Weight (kg)",
                    style: AppTextStyle.medium16.copyWith(
                      color: AppColors.lavenderColor,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                _buildIncrementRow(
                  value: weight,
                  onAdd: () => setState(() => weight++),
                  onRemove: () {
                    if (weight > 20) setState(() => weight--);
                  },
                ),

                const SizedBox(height: 30),

                // Calculate button
                ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate() &&
                        gender.isNotEmpty) {
                      final userBmi = UserBmiModel(
                        name: nameController.text,
                        birthDate: birthController.text,
                        gender: gender,
                        height: height,
                        weight: weight,
                        bmi: 0,
                      );

                      Navigator.pushReplacementNamed(
                        context,
                        AppRoutes.resultScreen,
                        arguments: userBmi,
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.lavenderColor,
                    minimumSize: const Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text("Calculate BMI", style: AppTextStyle.bold22White),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // TextField Builder
  Widget _buildTextField(TextEditingController controller, String hint,TextInputType inputType) {
    return TextFormField(
      controller: controller,
      keyboardType: inputType,
      keyboardAppearance: Brightness.light,
      decoration: InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: AppColors.verylightBlue,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.symmetric(
          vertical: 14,
          horizontal: 16,
        ),
      ),
      validator: (v) => v!.isEmpty ? "This field is required" : null,
    );
  }

  // Gender Option Builder
  Widget _buildGenderOption(String label, Widget image) {
    return GestureDetector(
      onTap: () => setState(() => gender = label),
      child: Column(
        children: [
          Container(
            width: 120,
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.verylightBlue,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: gender == label
                    ? AppColors.lavenderColor
                    : Colors.transparent,
                width: 2,
              ),
            ),
            child: image,
          ),
          const SizedBox(height: 6),
          Text(
            label,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w400,
              color: AppColors.lavenderColor,
              // AppTextStyle.medium16
            ),
          ),
        ],
      ),
    );
  }

  // Increment Row Builder
  Widget _buildIncrementRow({
    required double value,
    required VoidCallback onAdd,
    required VoidCallback onRemove,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: AppColors.verylightBlue,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(onPressed: onRemove, icon: const Icon(Icons.remove)),
          Text(
            value.toStringAsFixed(0),
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.lavenderColor,
              //AppTextStyle.medium16.copyWith(
              // fontWeight: FontWeight.bold,
            ),
          ),
          IconButton(onPressed: onAdd, icon: const Icon(Icons.add)),
        ],
      ),
    );
  }
}