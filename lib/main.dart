import 'package:flutter/material.dart';

void main() {
  runApp(const VoltexApp());
}

class VoltexApp extends StatelessWidget {
  const VoltexApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'VOLTEX',
      theme: ThemeData.dark(),
      home: Scaffold(
        backgroundColor: const Color(0xFF080E1C),
        appBar: AppBar(
          title: const Text('VOLTEX'),
          backgroundColor: const Color(0xFF12243B),
        ),
        body: const Center(
          child: Text(
            'به VOLTEX خوش آمدید',
            style: TextStyle(
              fontSize: 25,
              color: Color(0xFF238BFF),
            ),
          ),
        ),
      ),
    );
  }
}
