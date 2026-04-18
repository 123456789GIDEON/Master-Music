class Merch {
  String name;
  String price;
  String description;
  String imageAsset;

  Merch({
    required this.name,
    required this.price,
    required this.description,
    required this.imageAsset,
  });
}

// GANTI nama file gambar di bawah sesuai dengan nama file kamu di folder assets/images
var merchList = [
  Merch(
    name: 'Rollfast "Pajeromon" Action Figure',
    price: 'Rp 150.000',
    description: 'Figur koleksi yang terinspirasi dari karakter ikonis Rollfast, menampilkan desain "Pajeromon" yang penuh detail, gagah, dan bernuansa futuristik. Action figure ini hadir dengan tampilan dinamis, pose yang kuat, serta elemen visual yang mencerminkan karakteristik khas Rollfast.',
    imageAsset: 'assets/images/actionfigure.jpg',
  ),
  Merch(
    name: '.Feast "Ouroboros" T-Shirt',
    price: 'Rp 219.000',
    description: 'Kaos edisi khusus yang terinspirasi dari simbol "Ouroboros" dalam estetika khas .Feast. Desainnya menghadirkan visual yang bold, penuh makna siklus tanpa akhir, serta nuansa gelap yang identik dengan karakter musik mereka.',
    imageAsset: 'assets/images/baju.jpg',
  ),
  Merch(
    name: 'Enola "Commit Death" Infernal Red Splatter Vinyl',
    price: 'Rp 450.000',
    description: 'Rilisan edisi spesial dalam bentuk piringan hitam dengan desain infernal red splatter yang mencolok dan kolektibel. Visualnya mencerminkan atmosfer gelap dan intens dari rilisan "Commit Death".',
    imageAsset: 'assets/images/vinyl.jpg',
  ),
  // Kamu bisa copy paste blok di atas untuk menambah item lagi
];