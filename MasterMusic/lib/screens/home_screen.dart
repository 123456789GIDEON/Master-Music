import 'package:flutter/material.dart';
import 'package:music_merch/model/merch.dart';
import 'package:music_merch/screens/detail_screen.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Music Merch Catalog'),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
      ),
      // PERBAIKAN: LayoutBuilder aman untuk responsif
      body: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          if (constraints.maxWidth <= 600) {
            return MerchGrid(gridCount: 2);
          } else if (constraints.maxWidth <= 1200) {
            return MerchGrid(gridCount: 4);
          } else {
            return MerchGrid(gridCount: 6);
          }
        },
      ),
    );
  }
}

class MerchGrid extends StatelessWidget {
  final int gridCount;

  MerchGrid({required this.gridCount});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: gridCount,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          childAspectRatio: 2 / 3,
        ),
        itemCount: merchList.length,
        itemBuilder: (context, index) {
          final Merch place = merchList[index];
          return InkWell(
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) {
                return DetailScreen(merch: place);
              }));
            },
            child: Card(
              elevation: 4,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // PERBAIKAN: Expanded wajib dipakai agar gambar mengisi sisa ruang atas
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.vertical(top: Radius.circular(4)),
                      child: Image.asset(
                        place.imageAsset,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // PERBAIKAN: maxLines & overflow mencegah teks nabrak ke bawah
                        Text(
                          place.name,
                          style: TextStyle(fontSize: 16.0, fontWeight: FontWeight.bold),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        SizedBox(height: 5),
                        Text(
                          place.price,
                          style: TextStyle(color: Colors.redAccent),
                          maxLines: 1, // Harga juga dibatasi 1 baris
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}