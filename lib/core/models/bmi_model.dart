abstract class BmiModel {
  String name ;
  String birthDate;
  String gender;
  double height;
  double weight;
  double bmi;

  BmiModel({
    required this.name,
    required this.birthDate,
    required this.gender,
    required this.height,
    required this.weight,
    required this.bmi
  });

  double calculateBmi() {
    return weight / ((height / 100) * (height / 100));
  }

  String getBmiCategory() {
    double bmi = calculateBmi();

    if (0 <bmi && bmi < 18.5){ return "Underweight";}
    else if (bmi < 24.9) {return "Normal weight";}
    else if (bmi < 29.9) {return "Overweight";}
    else{return "Obese";}
}

}