import 'package:flutter/material.dart';

import '../widgets/gender_card.dart';
import '../widgets/counter_card.dart';
import 'result_screen.dart';

enum Gender {
  male,
  female,
}

class BmiScreen extends StatefulWidget {
  const BmiScreen({super.key});

  @override
  State<BmiScreen> createState() => _BmiScreenState();
}

class _BmiScreenState extends State<BmiScreen> {
  Gender? selectedGender;

  double height = 174;
  int weight = 60;
  int age = 29;

  void increaseWeight() {
    setState(() {
      weight++;
    });
  }

  void decreaseWeight() {
    if (weight > 1) {
      setState(() {
        weight--;
      });
    }
  }

  void increaseAge() {
    setState(() {
      age++;
    });
  }

  void decreaseAge() {
    if (age > 1) {
      setState(() {
        age--;
      });
    }
  }

  void calculateBmi() {
    if (selectedGender == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select your gender'),
        ),
      );

      return;
    }

    double heightInMeters = height / 100;

    double bmi =
        weight / (heightInMeters * heightInMeters);

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ResultScreen(
          bmi: bmi,
          age: age,
          gender: selectedGender!,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF090E21),
        elevation: 0,
        title: const Text(
          'BMI CALCULATOR',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Row(
                children: [
                  GenderCard(
                    icon: Icons.male,
                    label: 'MALE',
                    isSelected:
                        selectedGender == Gender.male,
                    onTap: () {
                      setState(() {
                        selectedGender = Gender.male;
                      });
                    },
                  ),

                  GenderCard(
                    icon: Icons.female,
                    label: 'FEMALE',
                    isSelected:
                        selectedGender == Gender.female,
                    onTap: () {
                      setState(() {
                        selectedGender = Gender.female;
                      });
                    },
                  ),
                ],
              ),
            ),

            Expanded(
              child: Container(
                width: double.infinity,
                margin: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFF1D1E33),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  mainAxisAlignment:
                      MainAxisAlignment.center,
                  children: [
                    const Text(
                      'HEIGHT',
                      style: TextStyle(
                        color: Color(0xFF8D8E98),
                        fontSize: 18,
                      ),
                    ),

                    Row(
                      mainAxisAlignment:
                          MainAxisAlignment.center,
                      crossAxisAlignment:
                          CrossAxisAlignment.baseline,
                      textBaseline:
                          TextBaseline.alphabetic,
                      children: [
                        Text(
                          height.round().toString(),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 50,
                            fontWeight:
                                FontWeight.bold,
                          ),
                        ),
                        const Text(
                          ' cm',
                          style: TextStyle(
                            color: Color(0xFF8D8E98),
                            fontSize: 18,
                          ),
                        ),
                      ],
                    ),

                    Slider(
                      value: height,
                      min: 100,
                      max: 220,
                      activeColor:
                          const Color(0xFFEB1555),
                      inactiveColor:
                          const Color(0xFF8D8E98),
                      thumbColor:
                          const Color(0xFFEB1555),
                      onChanged: (newValue) {
                        setState(() {
                          height = newValue;
                        });
                      },
                    ),
                  ],
                ),
              ),
            ),

            Expanded(
              child: Row(
                children: [
                  CounterCard(
                    title: 'WEIGHT',
                    value: weight,
                    onMinus: decreaseWeight,
                    onPlus: increaseWeight,
                  ),

                  CounterCard(
                    title: 'AGE',
                    value: age,
                    onMinus: decreaseAge,
                    onPlus: increaseAge,
                  ),
                ],
              ),
            ),

            SizedBox(
              width: double.infinity,
              height: 70,
              child: ElevatedButton(
                onPressed: calculateBmi,
                style: ElevatedButton.styleFrom(
                  backgroundColor:
                      const Color(0xFFEB1555),
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.zero,
                  ),
                ),
                child: const Text(
                  'CALCULATE',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}