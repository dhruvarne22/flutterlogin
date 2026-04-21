import 'package:flutter/material.dart';
import 'pages/login_page.dart';
import 'pages/home_page.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Login',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/':           (_) => const LoginPage(),
        '/home':       (_) => const HomePage(),
        '/admin':      (_) => const HomePage(),
        '/hr':         (_) => const HomePage(),
        '/supervisor': (_) => const HomePage(),
      },
    );
  }
}