import 'package:flutter/material.dart';

import 'page/main1.dart' as person1;
import 'page/main2.dart' as person2;
import 'page/main3.dart' as person3;

void main() {
  runApp(const MasterApp());
}

class MasterApp extends StatelessWidget {
  const MasterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Combined Team App',
      theme: ThemeData(primarySwatch: Colors.indigo),
      home: const MainEntryScreen(),
    );
  }
}

class MainEntryScreen extends StatelessWidget {
  const MainEntryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('แอปหลัก (ศูนย์รวมผลงาน)'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            const Text('เลือกดูผลงานของแต่ละคน', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            
            buildMenuCard(
              context, 
              title: 'Not The Ultimate JEK', 
              color: const Color.fromARGB(255, 39, 244, 255),
              destination: const person1.AppPerson1(),
            ),

            buildMenuCard(
              context, 
              title: 'Aungungek: rah ra roah', 
              color: Colors.green,
              destination: const person2.EkkankoonPage(),
            ),

            buildMenuCard(
              context, 
              title: 'เวียร์ออทิสติก', 
              color: Colors.orange,
              destination: const person3.NattanonPage(), 
            ),

          ],
        ),
      ),
    );
  }

  Widget buildMenuCard(BuildContext context, {required String title, required Color color, required Widget destination}) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.symmetric(vertical: 10),
      child: ListTile(
        leading: CircleAvatar(backgroundColor: color),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => destination),
          );
        },
      ),
    );
  }
}