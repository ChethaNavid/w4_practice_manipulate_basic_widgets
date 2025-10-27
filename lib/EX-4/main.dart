import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Container(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            CustomCard(text: "OOP", color: Colors.blue[100]!),
            const SizedBox(height: 10),
            CustomCard(text: "DART", color: Colors.blue[300]!),
            const SizedBox(height: 10),
            CustomCard(text: "FLUTTER", gradient: LinearGradient(colors: [Colors.blue[600]!, Colors.blue[900]!])),
          ],
        )
      ),
    );
  }
}

class CustomCard extends StatelessWidget {
  final String text;
  final Color color;
  final Gradient? gradient;

  const CustomCard({
    super.key,
    required this.text,
    this.color = Colors.blue,
    this.gradient,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(50),
        color: gradient == null ? color : null,
        gradient: gradient, // use gradient if provided
      ),
      padding: const EdgeInsets.all(5),
      child: Center(
        child: Text(
          text,
          style: TextStyle(
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}