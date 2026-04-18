import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class ReportsScreen extends StatefulWidget {
  const ReportsScreen({super.key});

  @override
  State<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends State<ReportsScreen> {
  final List<double> monthlyRevenue = [32, 45, 38, 52, 48, 55, 60, 58, 65, 70, 68, 75]; // 12 tháng

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Thống kê tổng quan
            Row(
              children: [
                _buildStatCard('Tổng thu năm', '685 triệu', Icons.trending_up, Colors.green),
                const SizedBox(width: 12),
                _buildStatCard('Tỷ lệ lấp đầy', '92%', Icons.home_work, Colors.blue),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                _buildStatCard('Phòng đang thuê', '75', Icons.person, Colors.orange),
                const SizedBox(width: 12),
                _buildStatCard('Nợ phải thu', '28 triệu', Icons.warning_amber, Colors.red),
              ],
            ),
            const SizedBox(height: 24),

            // Biểu đồ doanh thu theo tháng
            Card(
              elevation: 3,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Doanh thu theo tháng (2026)', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 16),
                    SizedBox(
                      height: 220,
                      child: LineChart(
                        LineChartData(
                          gridData: const FlGridData(show: true),
                          titlesData: FlTitlesData(
                            bottomTitles: AxisTitles(
                              sideTitles: SideTitles(
                                showTitles: true,
                                getTitlesWidget: (value, meta) {
                                  const months = ['T1','T2','T3','T4','T5','T6','T7','T8','T9','T10','T11','T12'];
                                  if (value.toInt() >= 0 && value.toInt() < months.length) {
                                    return Text(months[value.toInt()], style: const TextStyle(fontSize: 10));
                                  }
                                  return const Text('');
                                },
                              ),
                            ),
                            leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, reservedSize: 40)),
                          ),
                          borderData: FlBorderData(show: true),
                          lineBarsData: [
                            LineChartBarData(
                              spots: List.generate(monthlyRevenue.length, (i) => FlSpot(i.toDouble(), monthlyRevenue[i])),
                              isCurved: true,
                              color: const Color(0xFF1E88E5),
                              barWidth: 4,
                              dotData: const FlDotData(show: true),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Top phòng thu nhập cao
            const Text('Top phòng thu nhập cao nhất', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            _buildTopRoom('Phòng 302', 'Suite', '15.000.000 VNĐ/tháng', 'Phạm Thị D'),
            _buildTopRoom('Phòng 201', 'Deluxe', '12.000.000 VNĐ/tháng', 'Trần Thị B'),
            _buildTopRoom('Phòng 202', 'Suite', '15.000.000 VNĐ/tháng', 'Lê Văn C'),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 10)],
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 32),
            const SizedBox(height: 12),
            Text(value, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            Text(title, style: const TextStyle(fontSize: 13, color: Colors.grey), textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }

  Widget _buildTopRoom(String room, String type, String rent, String tenant) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: const Icon(Icons.star, color: Colors.amber),
        title: Text('$room - $type'),
        subtitle: Text(tenant),
        trailing: Text(rent, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.green)),
      ),
    );
  }
}