import 'package:flutter/material.dart';

class FinanceScreen extends StatefulWidget {
  const FinanceScreen({super.key});

  @override
  State<FinanceScreen> createState() => _FinanceScreenState();
}

class _FinanceScreenState extends State<FinanceScreen> {
  final List<Map<String, dynamic>> invoices = [
    {'room': '101', 'tenant': 'Nguyễn Văn A', 'amount': 5000000, 'date': '15/04/2026', 'paid': true},
    {'room': '201', 'tenant': 'Trần Thị B', 'amount': 12000000, 'date': '12/04/2026', 'paid': false},
    {'room': '302', 'tenant': 'Phạm Thị D', 'amount': 12000000, 'date': '10/04/2026', 'paid': true},
  ];

  int totalRevenue = 45000000;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // Thống kê
          Row(
            children: [
              _statCard('Tổng thu tháng', '$totalRevenue VNĐ', Icons.attach_money, Colors.green),
              const SizedBox(width: 12),
              _statCard('Nợ chưa thu', '8.000.000 VNĐ', Icons.warning, Colors.red),
            ],
          ),
          const SizedBox(height: 16),

          const Text('Hóa đơn gần đây', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),

          Expanded(
            child: ListView.builder(
              itemCount: invoices.length,
              itemBuilder: (context, index) {
                final inv = invoices[index];
                return Card(
                  child: ListTile(
                    leading: CircleAvatar(child: Text(inv['room'])),
                    title: Text('Phòng ${inv['room']} - ${inv['tenant']}'),
                    subtitle: Text('Ngày ${inv['date']}'),
                    trailing: Text(
                      '${inv['amount']} VNĐ',
                      style: TextStyle(fontWeight: FontWeight.bold, color: inv['paid'] ? Colors.green : Colors.red),
                    ),
                    onTap: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Chi tiết hóa đơn phòng ${inv['room']}'))),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _statCard(String title, String value, IconData icon, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 8)],
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 32),
            const SizedBox(height: 8),
            Text(value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            Text(title, style: const TextStyle(color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}