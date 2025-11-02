import 'package:flutter/material.dart';

class DetailPage extends StatelessWidget {
  final String judul;
  final String deskripsi;
  final String gambarBuku;

  const DetailPage({
    super.key,
    required this.judul,
    required this.deskripsi,
    required this.gambarBuku,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(judul),
        backgroundColor: Colors.cyan,
      ),
      body: Center( 
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center, 
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Image.asset(
                gambarBuku,
                height: 250,
                fit: BoxFit.cover,
              ),
              const SizedBox(height: 20),
              Text(
                judul,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center, 
              ),
              const SizedBox(height: 10),
              Text(
                deskripsi,
                textAlign: TextAlign.center, 
                style: const TextStyle(fontSize: 16),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
