import 'package:flutter/material.dart';
import 'package:music_merch/screens/login_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // Menghilangkan pita 'Debug'
      title: 'Music Merch',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'Roboto', // Opsional: Jika ingin ganti font default
      ),
      home: LoginScreen(), // Halaman pertama yang dibuka
    );
  }
}