import 'package:flutter/material.dart';
import 'register_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Latihan Widget Dasar'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          TextButton.icon(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const RegisterPage()),
              );
            },
            icon: const Icon(Icons.person_add, color: Colors.white),
            label: const Text(
              'Register',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Center(
              child: Text(
                'Mulai Praktikum',
                style: TextStyle(
                  fontSize: 20,
                  color: Colors.blue,
                  fontWeight: FontWeight.bold,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),

            Container(
              width: 200.0,
              height: 100.0,
              color: Colors.orange,
              alignment: Alignment.center,
              child: const Text(
                'Ini dalam Container',
                style: TextStyle(color: Colors.white, fontSize: 18.0),
              ),
            ),

            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Icon(Icons.star, size: 50.0, color: Colors.amber),
                Text('Bintang 1', style: TextStyle(fontSize: 20.0)),
                SizedBox(height: 20.0),
                Icon(Icons.star_half, size: 50.0, color: Colors.amber),
              ],
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: const [
                Icon(Icons.home, size: 40.0, color: Colors.blue),
                Icon(Icons.search, size: 40.0, color: Colors.green),
                Icon(Icons.settings, size: 40.0, color: Colors.grey),
              ],
            ),

            Container(
              padding: const EdgeInsets.all(16.0),
              color: Colors.lightBlue[50],
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('Menu Pilihan', style: TextStyle(fontSize: 20.0)),
                  const SizedBox(height: 20.0),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: const [
                      Icon(Icons.coffee, size: 40.0, color: Colors.brown),
                      Icon(Icons.fastfood, size: 40.0, color: Colors.orange),
                      Icon(Icons.local_pizza, size: 40.0, color: Colors.red),
                    ],
                  ),
                ],
              ),
            ),

            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.network(
                  'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl.jpg',
                  width: 200.0,
                  height: 200.0,
                  fit: BoxFit.cover,
                ),
                const SizedBox(height: 10.0),
                const Text(
                  'Gambar dari Internet',
                  style: TextStyle(fontSize: 18.0),
                ),
              ],
            ),

            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'Silahkan klik tombol di bawah:',
                  style: TextStyle(fontSize: 18.0),
                ),
                const SizedBox(height: 10.0),
                ElevatedButton(
                  onPressed: () {
                    debugPrint('Tombol Berhasil di Klik!');
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 30.0,
                      vertical: 15.0,
                    ),
                  ),
                  child: const Text(
                    'Klik Saya',
                    style: TextStyle(color: Colors.white, fontSize: 16.0),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
