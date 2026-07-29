import 'package:flutter/material.dart';

import 'AmountCalculatorScreen.dart';
import 'CalculatorScreen.dart';
import 'WeightCalculatorScreen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  Widget buildCard({
    required BuildContext context,
    required String title,
    required IconData icon,
    required Widget screen,
    required List<Color> colors,
  }) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => screen),
        );
      },
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 12),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: LinearGradient(colors: colors),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(.15),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Row(
          children: [
            Icon(
              icon,
              size: 40,
              color: Colors.white,
            ),
            const SizedBox(width: 20),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const Icon(
              Icons.arrow_forward_ios,
              color: Colors.white,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xff0f172a),
              Color(0xff1e293b),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                const SizedBox(height: 30),
                const Icon(
                  Icons.calculate,
                  color: Colors.white,
                  size: 80,
                ),
                const SizedBox(height: 10),
                const Text(
                  "Smart Calculator",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 40),

                buildCard(
                  context: context,
                  title: "Weight Calculator",
                  icon: Icons.scale,
                  screen: const WeightCalculatorScreen(),
                  colors: const [
                    Color(0xff4facfe),
                    Color(0xff00f2fe),
                  ],
                ),

                buildCard(
                  context: context,
                  title: "Amount Calculator",
                  icon: Icons.currency_rupee,
                  screen: const AmountCalculatorScreen(),
                  colors: const [
                    Color(0xffff9966),
                    Color(0xffff5e62),
                  ],
                ),

                buildCard(
                  context: context,
                  title: "Calculator",
                  icon: Icons.calculate_outlined,
                  screen: const CalculatorScreen(),
                  colors: const [
                    Color(0xff56ab2f),
                    Color(0xffa8e063),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}