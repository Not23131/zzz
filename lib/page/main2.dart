import 'package:flutter/material.dart';

class EkkankoonPage extends StatelessWidget {
  const EkkankoonPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ข้อมูลส่วนตัว'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Text(
              'ชื่อ: เอกกัลย์กุล มโนมัยนุกุล',
              style: TextStyle(fontSize: 20),
            ),
            SizedBox(height: 10),
            Text(
              'เกิดวันที่: 1 มิถุนายน พ.ศ. 2549',
              style: TextStyle(fontSize: 18),
            ),
            SizedBox(height: 30),
            _BackButton(),
          ],
        ),
      ),
    );
  }
}

class _BackButton extends StatelessWidget {
  const _BackButton({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        Navigator.pop(context);
      },
      child: const Text('กลับไปหน้า Main'),
    );
  }
}
