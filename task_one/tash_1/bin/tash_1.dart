void main() {
  const double monthlyFee = 450;
  final int memberId = 1024;
  final String memberName = 'Youssef';
  int age = 24;
  double weight = 80.0;
  double height = 1.78;
  weight = 78.5;
  bool isActive = true;
  late String coachName;
  coachName = 'Captain Hamada';
  double bmi = weight / (height * height);
  String category;
  if (bmi < 18.5) {
    category = 'نحيف';
  } else if (bmi < 25) {
    category = 'طبيعي';
  } else {
    category = 'زيادة وزن';
  }
  print('''
========== GYM CARD ==========
ID: $memberId
Name: $memberName
Age: $age | Weight: $weight kg | Height: $height m
BMI: ${bmi.toStringAsFixed(1)} ($category)
Coach: $coachName
Active: $isActive
Monthly fee: $monthlyFee EGP
==============================
''');
}
