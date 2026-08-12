import 'package:flutter/material.dart';
import 'bmi_screen.dart';

class ResultScreen extends StatelessWidget {
  final double bmi;
  final int age;
  final Gender gender;

  const ResultScreen({
    super.key,
    required this.bmi,
    required this.age,
    required this.gender,
  });

  String getResult() {
    if (bmi < 18.5) {
      return 'UNDERWEIGHT';
    } else if (bmi < 25) {
      return 'NORMAL';
    } else if (bmi < 30) {
      return 'OVERWEIGHT';
    } else {
      return 'OBESE';
    }
  }

  String getMessage() {
    if (bmi < 18.5) {
      return 'You are below the normal weight range.';
    } else if (bmi < 25) {
      return 'You have a normal body weight. Good job!';
    } else if (bmi < 30) {
      return 'You are above the normal weight range.';
    } else {
      return 'Your BMI is in the obesity range.';
    }
  }

  String getGender() {
    if (gender == Gender.male) {
      return 'Male';
    } else {
      return 'Female';
    }
  }

  Color getResultColor() {
    if (bmi >= 18.5 && bmi < 25) {
      return Colors.green;
    }

    return const Color(0xFFEB1555);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF090E21),

      appBar: AppBar(
        backgroundColor: const Color(0xFF090E21),
        elevation: 0,
        title: const Text(
          'BMI RESULT',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Your Result',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),

              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFF1D1E33),
                    borderRadius:
                        BorderRadius.circular(12),
                  ),
                  child: Column(
                    mainAxisAlignment:
                        MainAxisAlignment.spaceEvenly,
                    children: [
                      Text(
                        getResult(),
                        style: TextStyle(
                          color: getResultColor(),
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      Text(
                        bmi.toStringAsFixed(1),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 90,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      Column(
                        children: [
                          Text(
                            'Age: $age',
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 18,
                            ),
                          ),

                          const SizedBox(height: 8),

                          Text(
                            'Gender: ${getGender()}',
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 18,
                            ),
                          ),
                        ],
                      ),

                      Padding(
                        padding:
                            const EdgeInsets.symmetric(
                          horizontal: 25,
                        ),
                        child: Text(
                          getMessage(),
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 15),

              SizedBox(
                height: 65,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        const Color(0xFFEB1555),
                  ),
                  child: const Text(
                    'RE-CALCULATE',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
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