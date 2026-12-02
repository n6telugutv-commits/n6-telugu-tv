import 'package:flutter/material.dart';

class ReporterLoginScreen extends StatelessWidget {
  const ReporterLoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Reporter Login')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Image.asset('assets/images/n6_telugu_tv_logo.png', height: 120, fit: BoxFit.contain),
            const SizedBox(height: 8),
            const Icon(Icons.assignment_ind_outlined, size: 52, color: Color(0xFF082B67)),
            const SizedBox(height: 16),
            const Text('రిపోర్టర్ లాగిన్', textAlign: TextAlign.center,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 24),
            const TextField(decoration: InputDecoration(labelText: 'Reporter ID', border: OutlineInputBorder())),
            const SizedBox(height: 12),
            const TextField(obscureText: true, decoration: InputDecoration(labelText: 'Password', border: OutlineInputBorder())),
            const SizedBox(height: 16),
            FilledButton(onPressed: null, child: const Text('లాగిన్ (Firebase అనుసంధానం తర్వాత)')),
            TextButton(onPressed: () {}, child: const Text('కొత్త రిపోర్టర్ నమోదు అభ్యర్థన')),
            const Text('గమనిక: Admin ఆమోదించిన రిపోర్టర్లకే యాక్సెస్ ఇవ్వాలి.',
                textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}
