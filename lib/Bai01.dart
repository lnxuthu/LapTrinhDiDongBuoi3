import 'package:flutter/material.dart';

class Bai01 extends StatelessWidget {
  const Bai01({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        leading: const Icon(Icons.home),
        title: const Text('Thông tin sinh viên'),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 70,
              backgroundImage: AssetImage('assets/images/bai1.jpg'),
            ),
            const SizedBox(height: 20),
            const Text(
              'Họ và tên: Nguyễn Văn A',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'MSSV: 2001221234',
              style: TextStyle(fontSize: 18, color: Colors.red),
            ),
            const SizedBox(height: 5),
            const Text(
              'Lớp: 13DHTH02',
              style: TextStyle(fontSize: 18, color: Colors.red),
            ),
            const SizedBox(height: 5),
            const Text(
              'Khóa: 13 Đại học',
              style: TextStyle(fontSize: 18, color: Colors.red),
            ),
            const SizedBox(height: 5),
            const Text(
              'Ngành: Công nghệ thông tin',
              style: TextStyle(fontSize: 18, color: Colors.red),
            ),
            const SizedBox(height: 5),
            const Text(
              'Trường: Đại học Công Thương\nThành phố Hồ Chí Minh',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 18, color: Colors.red),
            ),
            const Spacer(),
            SizedBox(
              width: 160,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey[300],
                  foregroundColor: Colors.black,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                child: const Text('Trở về'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
