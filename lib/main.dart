import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: DicePage(),
    );
  }
}

class DicePage extends StatefulWidget {
  const DicePage({super.key});

  @override
  State<DicePage> createState() => _DicePageState();
}

class _DicePageState extends State<DicePage> {
  int dice1 = 1;
  int dice2 = 1;

  void rollDice() {
    setState(() {
      dice1 = Random().nextInt(6) + 1;
      dice2 = Random().nextInt(6) + 1;
    });
  }

  String getDiceImage(int number) {
    switch (number) {
      case 1:
        return "images/dice-one-svgrepo-com.svg";
      case 2:
        return "images/dice-two-svgrepo-com.svg";
      case 3:
        return "images/dice-three-svgrepo-com.svg";
      case 4:
        return "images/dice-four-svgrepo-com.svg";
      case 5:
        return "images/dice-svgrepo-com (1).svg";
      case 6:
        return "images/dice-six-svgrepo-com.svg";
      default:
        return "images/dice-one-svgrepo-com.svg";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Click To Roll",
              style: TextStyle(color: Colors.white, fontSize: 24),
            ),
            const SizedBox(height: 15),
            Text(
              "Sum is ${dice1 + dice2}",
              style: const TextStyle(color: Colors.white, fontSize: 20),
            ),
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SvgPicture.asset(getDiceImage(dice1), width: 100, height: 100),
                const SizedBox(width: 20),
                SvgPicture.asset(getDiceImage(dice2), width: 100, height: 100),
              ],
            ),
            const SizedBox(height: 40),
            ElevatedButton(onPressed: rollDice, child: const Text("Roll")),
          ],
        ),
      ),
    );
  }
}
