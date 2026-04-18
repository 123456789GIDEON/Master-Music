import 'package:flutter/material.dart';
import 'package:music_merch/screens/home_screen.dart';

class LoginScreen extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  String _name = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      // PERBAIKAN: Gunakan Center agar konten di tengah,
      // tapi bungkus dengan SingleChildScrollView agar bisa discroll saat keyboard muncul
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.music_note, size: 100, color: Colors.black),
                SizedBox(height: 20),
                Text(
                  'Music Merch',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 20),
                TextField(
                  decoration: InputDecoration(
                    hintText: 'Masukkan Nama Kamu',
                    border: OutlineInputBorder(),
                  ),
                  onChanged: (String value) {
                    setState(() {
                      _name = value;
                    });
                  },
                ),
                SizedBox(height: 20),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    foregroundColor: Colors.white,
                    minimumSize: Size(double.infinity, 50), // Tombol lebar penuh
                  ),
                  onPressed: () {
                    if (_name.isNotEmpty) {
                      Navigator.pushReplacement(context,
                          MaterialPageRoute(builder: (context) {
                            return HomeScreen();
                          }));
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Nama tidak boleh kosong!')),
                      );
                    }
                  },
                  child: Text('Masuk'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}