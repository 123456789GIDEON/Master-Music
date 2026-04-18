import 'package:flutter/material.dart';
import 'package:music_merch/model/merch.dart';

class DetailScreen extends StatelessWidget {
  final Merch merch;

  DetailScreen({required this.merch});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // PERBAIKAN: SingleChildScrollView adalah kunci agar deskripsi panjang tidak overflow
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Stack(
              children: [
                Image.asset(merch.imageAsset, fit: BoxFit.cover, width: double.infinity),
                // PERBAIKAN: SafeArea agar tombol back tidak ketutup status bar
                SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: CircleAvatar(
                      backgroundColor: Colors.white,
                      child: IconButton(
                        icon: Icon(Icons.arrow_back, color: Colors.black),
                        onPressed: () {
                          Navigator.pop(context);
                        },
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    merch.name,
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),
                  Text(
                    merch.price,
                    style: TextStyle(fontSize: 20, color: Colors.redAccent),
                  ),
                  SizedBox(height: 16),
                  Text(
                    merch.description,
                    style: TextStyle(fontSize: 16),
                    textAlign: TextAlign.justify,
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Barang berhasil dibeli!')),
                  );
                },
                child: Text('Beli Sekarang'),
                style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(vertical: 16) // Tombol lebih tinggi biar enak ditekan
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}