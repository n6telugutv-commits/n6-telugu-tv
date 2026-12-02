import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'screens/home_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Before running: configure Firebase for Android/iOS and add
  // the generated firebase_options.dart using FlutterFire CLI.
  // Then uncomment Firebase.initializeApp below.
  //
  // await Firebase.initializeApp(
  //   options: DefaultFirebaseOptions.currentPlatform,
  // );

  runApp(const N6TeluguTvApp());
}

class N6TeluguTvApp extends StatelessWidget {
  const N6TeluguTvApp({super.key});

  @override
  Widget build(BuildContext context) {
    const navy = Color(0xFF082B67);
    return MaterialApp(
      title: 'N6 TELUGU TV',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: navy),
        scaffoldBackgroundColor: const Color(0xFFF4F7FC),
        appBarTheme: const AppBarTheme(
          backgroundColor: navy,
          foregroundColor: Colors.white,
          centerTitle: false,
        ),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}
