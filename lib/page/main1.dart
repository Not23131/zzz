import 'package:flutter/material.dart';

void main() {
  runApp(const AppPerson1());
}

class AppPerson1 extends StatelessWidget {
  const AppPerson1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ธนนันท์'),
        backgroundColor: Colors.blue,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.person, size: 100, color: Colors.blue),
            const SizedBox(height: 20),
            const Text(
              'ยินดีต้อนรับ',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                print('กดปุ่มในหน้าคนที่ 1');
              },
              child: const Text('กดเล่นได้'),
            ),
          ],
        ),
      ),
    );
  }
}