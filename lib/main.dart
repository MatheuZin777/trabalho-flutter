import 'package:flut/doacoes.dart';
import 'package:flut/home.dart';
import 'package:flut/login.dart';
import 'package:flutter/material.dart';
import 'package:flut/instituacao.dart';
import 'package:flut/splash.dart'; 

void main() {
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Meu App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      initialRoute: '/splash', 
      routes: {
        '/splash': (context) => const Splash(),
        '/': (context) => const Login(),
        '/home': (context) => const HomeScreen(),
        '/instituicao': (context) => const InstitutionsScreen(),
        '/doacoes': (context) => const DoacaoScreen(),
      },
    );
  }
}