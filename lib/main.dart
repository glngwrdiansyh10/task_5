import 'package:flutter/material.dart';
import 'package:task5/detail_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Katalog Buku',
      home: HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> books = [
      'Laskar Pelangi',
      'Semangkuk Mie Ayam Sebelum Mati',
      'Bumi',
      'Matahari',
      'Black Clover',
    ];

    final List<String> descriptions = [
      'Novel karya Andrea Hirata yang menceritakan perjuangan anak-anak Belitong meraih pendidikan.',
      'Kumpulan cerita kehidupan yang penuh makna dan cita rasa.',
      'Kisah petualangan remaja dengan kekuatan elemen bumi karya Tere Liye.',
      'Lanjutan seri Bumi yang menggambarkan dunia dengan kekuatan cahaya.',
      'Manga fantasi yang menceritakan perjuangan Asta, seorang pejuang tanpa sihir, untuk menjadi Kaisar Sihir.',
    ];

    final List<String> gambarBukuList = [
      'assets/images/laskar_pelangi.jpg',
      'assets/images/mie_ayam.jpg',
      'assets/images/bumi.jpg',
      'assets/images/matahari.jpg',
      'assets/images/black_clover.jpg', 
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Buku'),
        centerTitle: true,
        backgroundColor: Colors.cyan,
      ),
      body: ListView.builder(
        itemCount: books.length,
        itemBuilder: (context, index) {
          final book = books[index];
          final deskripsi = descriptions[index];
          final gambarBuku = gambarBukuList[index];

          return ListTile(
            title: Text(book),
            trailing: const Icon(Icons.arrow_right),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DetailPage(
                    judul: book,
                    deskripsi: deskripsi,
                    gambarBuku: gambarBuku,
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
