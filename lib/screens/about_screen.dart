import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Về ứng dụng')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Icon(Icons.home_work, size: 100, color: Color(0xFF1E88E5)),
            const SizedBox(height: 20),
            const Text('Quản Lý Phòng Trọ', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
            const Text('Phiên bản 1.0.0', style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 30),
            const Text('Ứng dụng giúp chủ nhà trọ quản lý phòng, thu tiền, hợp đồng và báo cáo một cách dễ dàng.', textAlign: TextAlign.center),
            const SizedBox(height: 40),
            const Text('Phát triển bởi Nguyễn Trung Chiến', style: TextStyle(fontWeight: FontWeight.w500)),
            const Text('Hà Nội, Việt Nam • 2026'),
            const Spacer(),
            const Text('© 2026 All Rights Reserved', style: TextStyle(color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}