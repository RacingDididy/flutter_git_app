import 'package:flutter/material.dart';
import 'home_page.dart'; // Mengimpor file kedua

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aplikasi Navigasi Albanie',
      debugShowCheckedModeBanner:
          false, // Menghilangkan banner debug di pojok kanan atas
      theme: ThemeData(
        useMaterial3: true, // Mengaktifkan desain Material 3 yang modern
        colorSchemeSeed:
            Colors.deepPurple, // Skema warna otomatis yang profesional
        fontFamily: 'Roboto',
      ),
      home: const FirstScreen(),
    );
  }
}

class FirstScreen extends StatelessWidget {
  const FirstScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Halaman Pertama',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Tambahan ikon untuk visual yang lebih menarik
              const Icon(
                Icons.explore_rounded,
                size: 80,
                color: Colors.deepPurple,
              ),
              const SizedBox(height: 24),
              const Text(
                'Selamat Datang di Layar Pertama!',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              const Text(
                'Tekan tombol di bawah untuk menguji sistem navigasi ke halaman selanjutnya.',
                style: TextStyle(fontSize: 16, color: Colors.black54),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),

              // Menggunakan FilledButton yang lebih modern dibanding ElevatedButton biasa
              FilledButton.icon(
                icon: const Icon(Icons.arrow_forward),
                label: const Text('Pergi ke Halaman Kedua'),
                style: FilledButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32,
                    vertical: 16,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  // Navigasi ke Halaman Kedua
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const HomePage()),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
