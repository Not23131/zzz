import 'package:flutter/material.dart';

class NattanonPage extends StatelessWidget {
  const NattanonPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('หน้าณัฐนนท์'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'ณัฐนนท์',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context); // กลับไปหน้า main
              },
              child: const Text('กลับไปหน้า Main'),
            ),
          ],
        ),
      ),
    );
  }
}