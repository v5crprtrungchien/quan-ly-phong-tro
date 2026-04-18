import 'package:flutter/material.dart';

class Tenant {
  final String id;
  final String roomNumber;
  final String name;
  final String phone;
  final String deposit;
  final DateTime contractStart;
  final DateTime contractEnd;

  Tenant({
    required this.id,
    required this.roomNumber,
    required this.name,
    required this.phone,
    required this.deposit,
    required this.contractStart,
    required this.contractEnd,
  });
}

// ================== PUBLIC STATE CLASS ==================
class TenantsScreen extends StatefulWidget {
  const TenantsScreen({super.key});

  @override
  State<TenantsScreen> createState() => TenantsScreenState();
}

// Public State (không có dấu _)
class TenantsScreenState extends State<TenantsScreen> {
  final List<Tenant> tenants = [];

  // Hàm công khai để thêm người thuê từ hợp đồng
  void addTenant(Tenant tenant) {
    setState(() {
      tenants.add(tenant);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: tenants.isEmpty
          ? const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.people_outline, size: 80, color: Colors.grey),
            SizedBox(height: 16),
            Text('Chưa có người thuê nào', style: TextStyle(fontSize: 18)),
            Text('Khi tạo hợp đồng mới, người thuê sẽ tự động xuất hiện tại đây',
                textAlign: TextAlign.center, style: TextStyle(color: Colors.grey)),
          ],
        ),
      )
          : ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: tenants.length,
        itemBuilder: (context, index) {
          final t = tenants[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: const Color(0xFF1E88E5),
                child: Text(t.roomNumber, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              ),
              title: Text(t.name, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text('Phòng ${t.roomNumber} • ${t.phone}'),
              trailing: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text('${t.deposit} VNĐ', style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.green)),
                  Text(
                    'Hết: ${t.contractEnd.day}/${t.contractEnd.month}/${t.contractEnd.year}',
                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ],
              ),
              onTap: () => _showTenantDetail(t),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Tính năng thêm thủ công đang phát triển...')),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showTenantDetail(Tenant tenant) {
    showModalBottomSheet(
      context: context,
      builder: (context) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Người thuê: ${tenant.name}', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Text('Phòng: ${tenant.roomNumber}'),
            Text('SĐT: ${tenant.phone}'),
            Text('Tiền cọc: ${tenant.deposit} VNĐ'),
            Text(
              'Hợp đồng: ${tenant.contractStart.day}/${tenant.contractStart.month}/${tenant.contractStart.year} → '
                  '${tenant.contractEnd.day}/${tenant.contractEnd.month}/${tenant.contractEnd.year}',
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Đóng'),
            ),
          ],
        ),
      ),
    );
  }
}