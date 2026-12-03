import 'package:flutter/material.dart';

void main() {
  runApp(const N6TeluguTV());
}

class N6TeluguTV extends StatelessWidget {
  const N6TeluguTV({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'N6 TELUGU TV',
      theme: ThemeData(
        colorSchemeSeed: Colors.blue,
        useMaterial3: true,
      ),
      home: const Scaffold(
        body: Center(
          child: Text(
            'N6 TELUGU TV',
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}
