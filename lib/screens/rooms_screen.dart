import 'package:flutter/material.dart';

/// Model Phòng (đơn giản, bạn có thể tách riêng sau)
class Room {
  final String id;
  final String roomNumber;
  final String type; // Phòng đơn, Phòng đôi, Suite...
  final String capacity;
  final String rent;
  final int floor;
  final String status; // "Đang thuê", "Trống", "Bảo trì"
  final String tenant;

  Room({
    required this.id,
    required this.roomNumber,
    required this.type,
    required this.capacity,
    required this.rent,
    required this.floor,
    required this.status,
    required this.tenant,
  });

  Color get statusColor {
    if (status == 'Đang thuê') return Colors.green;
    if (status == 'Trống') return Colors.blue;
    return Colors.orange;
  }
}

class RoomsScreen extends StatefulWidget {
  const RoomsScreen({super.key});

  @override
  State<RoomsScreen> createState() => _RoomsScreenState();
}

class _RoomsScreenState extends State<RoomsScreen> {
  List<Room> allRooms = [
    Room(id: '1', roomNumber: '101', type: 'Phòng đơn', capacity: '1 người', rent: '5.000.000 VNĐ', floor: 1, status: 'Đang thuê', tenant: 'Nguyễn Văn A'),
    Room(id: '2', roomNumber: '102', type: 'Phòng đôi', capacity: '2 người', rent: '8.000.000 VNĐ', floor: 1, status: 'Trống', tenant: ''),
    Room(id: '3', roomNumber: '103', type: 'Phòng đơn', capacity: '1 người', rent: '5.000.000 VNĐ', floor: 1, status: 'Bảo trì', tenant: ''),
    Room(id: '4', roomNumber: '201', type: 'Phòng cao cấp', capacity: '2 người', rent: '12.000.000 VNĐ', floor: 2, status: 'Đang thuê', tenant: 'Trần Thị B'),
    Room(id: '5', roomNumber: '202', type: 'Suite', capacity: '3 người', rent: '15.000.000 VNĐ', floor: 2, status: 'Đang thuê', tenant: 'Lê Văn C'),
    Room(id: '6', roomNumber: '203', type: 'Phòng đôi', capacity: '2 người', rent: '8.000.000 VNĐ', floor: 2, status: 'Trống', tenant: ''),
    Room(id: '7', roomNumber: '301', type: 'Phòng đơn', capacity: '1 người', rent: '5.000.000 VNĐ', floor: 3, status: 'Trống', tenant: ''),
    Room(id: '8', roomNumber: '302', type: 'Phòng cao cấp', capacity: '2 người', rent: '12.000.000 VNĐ', floor: 3, status: 'Đang thuê', tenant: 'Phạm Thị D'),
  ];

  String searchQuery = '';
  String currentFilter = 'Tất cả';

  List<Room> get filteredRooms {
    return allRooms.where((room) {
      final matchesSearch = room.roomNumber.toLowerCase().contains(searchQuery.toLowerCase()) ||
          room.tenant.toLowerCase().contains(searchQuery.toLowerCase());
      final matchesFilter = currentFilter == 'Tất cả' ||
          room.status == currentFilter;
      return matchesSearch && matchesFilter;
    }).toList();
  }

  int get totalRooms => allRooms.length;
  int get occupied => allRooms.where((r) => r.status == 'Đang thuê').length;
  int get available => allRooms.where((r) => r.status == 'Trống').length;
  int get maintenance => allRooms.where((r) => r.status == 'Bảo trì').length;

  void _showAddRoom() {
    final roomNumberCtrl = TextEditingController();
    final rentCtrl = TextEditingController();
    String selectedType = 'Phòng đơn';
    String selectedStatus = 'Trống';
    String tenantName = '';
    int selectedFloor = 1;
    bool hasDeposit = false;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => StatefulBuilder(
        builder: (context, setModalState) => Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
            left: 16,
            right: 16,
            top: 16,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('Thêm Phòng Mới', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              TextField(controller: roomNumberCtrl, decoration: const InputDecoration(labelText: 'Số phòng'), keyboardType: TextInputType.number),
              DropdownButtonFormField<String>(
                value: selectedType,
                items: ['Phòng đơn', 'Phòng đôi', 'Suite', 'Phòng cao cấp']
                    .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                    .toList(),
                onChanged: (v) => setModalState(() => selectedType = v!),
                decoration: const InputDecoration(labelText: 'Loại phòng'),
              ),
              TextField(controller: rentCtrl, decoration: const InputDecoration(labelText: 'Giá thuê (VNĐ)'), keyboardType: TextInputType.number),
              DropdownButtonFormField<int>(
                value: selectedFloor,
                items: List.generate(5, (i) => i + 1).map((e) => DropdownMenuItem(value: e, child: Text('Tầng $e'))).toList(),
                onChanged: (v) => setModalState(() => selectedFloor = v!),
                decoration: const InputDecoration(labelText: 'Tầng'),
              ),
              DropdownButtonFormField<String>(
                value: selectedStatus,
                items: ['Trống', 'Đang thuê', 'Bảo trì']
                    .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                    .toList(),
                onChanged: (v) => setModalState(() {
                  selectedStatus = v!;
                  if (v != 'Đang thuê') tenantName = '';
                }),
                decoration: const InputDecoration(labelText: 'Trạng thái'),
              ),
              if (selectedStatus == 'Đang thuê')
                TextField(
                  decoration: const InputDecoration(labelText: 'Tên người thuê'),
                  onChanged: (value) => tenantName = value,
                ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Hủy'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        if (roomNumberCtrl.text.isEmpty) return;
                        setState(() {
                          allRooms.add(Room(
                            id: DateTime.now().toString(),
                            roomNumber: roomNumberCtrl.text,
                            type: selectedType,
                            capacity: selectedType.contains('đơn') ? '1 người' : '2 người',
                            rent: rentCtrl.text.isEmpty ? '5.000.000 VNĐ' : '${rentCtrl.text} VNĐ',
                            floor: selectedFloor,
                            status: selectedStatus,
                            tenant: tenantName,
                          ));
                        });
                        Navigator.pop(context);
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Đã thêm phòng ${roomNumberCtrl.text}')));
                      },
                      child: const Text('Lưu'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  void _showRoomDetail(Room room) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (context) => StatefulBuilder(
        builder: (context, setModalState) => Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Phòng ${room.roomNumber}', style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              Chip(label: Text(room.status), backgroundColor: room.statusColor.withOpacity(0.2)),
              DropdownButton<String>(
                value: room.status,
                items: ['Trống', 'Đang thuê', 'Bảo trì'].map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
                onChanged: (newStatus) {
                  if (newStatus != null) {
                    setState(() {
                      final index = allRooms.indexWhere((r) => r.id == room.id);
                      if (index != -1) {
                        allRooms[index] = Room(
                          id: room.id,
                          roomNumber: room.roomNumber,
                          type: room.type,
                          capacity: room.capacity,
                          rent: room.rent,
                          floor: room.floor,
                          status: newStatus,
                          tenant: newStatus == 'Đang thuê' ? room.tenant : '',
                        );
                      }
                    });
                    setModalState(() {}); // refresh bottom sheet
                  }
                },
              ),
              // ... các ListTile khác giữ nguyên như cũ
              const Divider(),
              Row(
                children: [
                  Expanded(child: OutlinedButton.icon(onPressed: () { Navigator.pop(context); _showEditRoom(room); }, icon: const Icon(Icons.edit), label: const Text('Sửa'))),
                  const SizedBox(width: 12),
                  Expanded(child: ElevatedButton.icon(onPressed: () { Navigator.pop(context); _deleteRoom(room); }, icon: const Icon(Icons.delete), label: const Text('Xóa'), style: ElevatedButton.styleFrom(backgroundColor: Colors.red))),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showEditRoom(Room room) {
    final roomNumberCtrl = TextEditingController(text: room.roomNumber);
    final typeCtrl = TextEditingController(text: room.type);
    final rentCtrl = TextEditingController(text: room.rent.replaceAll(' VNĐ', ''));

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom + 20, left: 20, right: 20, top: 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Sửa phòng ${room.roomNumber}', style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            TextField(controller: roomNumberCtrl, decoration: const InputDecoration(labelText: 'Số phòng')),
            TextField(controller: typeCtrl, decoration: const InputDecoration(labelText: 'Loại phòng')),
            TextField(controller: rentCtrl, decoration: const InputDecoration(labelText: 'Giá thuê (VNĐ)'), keyboardType: TextInputType.number),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  final index = allRooms.indexWhere((r) => r.id == room.id);
                  if (index != -1) {
                    allRooms[index] = Room(
                      id: room.id,
                      roomNumber: roomNumberCtrl.text,
                      type: typeCtrl.text,
                      capacity: room.capacity,
                      rent: '${rentCtrl.text} VNĐ',
                      floor: room.floor,
                      status: room.status,
                      tenant: room.tenant,
                    );
                  }
                });
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Đã cập nhật phòng')));
              },
              child: const Text('Lưu thay đổi'),
            ),
          ],
        ),
      ),
    );
  }

  void _deleteRoom(Room room) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Xác nhận xóa'),
        content: Text('Bạn có chắc muốn xóa phòng ${room.roomNumber}?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Hủy')),
          TextButton(
            onPressed: () {
              setState(() => allRooms.removeWhere((r) => r.id == room.id));
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Đã xóa phòng')));
            },
            child: const Text('Xóa', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Thống kê 4 card
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildStatCard('Tổng số phòng', totalRooms.toString(), Icons.home_work, Colors.blue),
                  const SizedBox(width: 12),
                  _buildStatCard('Đang thuê', occupied.toString(), Icons.person, Colors.green),
                  const SizedBox(width: 12),
                  _buildStatCard('Trống', available.toString(), Icons.bed_outlined, Colors.blue),
                  const SizedBox(width: 12),
                  _buildStatCard('Bảo trì', maintenance.toString(), Icons.build, Colors.orange),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Thanh tìm kiếm
            TextField(
              onChanged: (value) => setState(() => searchQuery = value),
              decoration: InputDecoration(
                hintText: 'Tìm theo số phòng hoặc người thuê...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 16),

            // Bộ lọc
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: ['Tất cả', 'Đang thuê', 'Trống', 'Bảo trì'].map((filter) {
                  final isSelected = currentFilter == filter;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: FilterChip(
                      selected: isSelected,
                      label: Text(filter),
                      onSelected: (selected) => setState(() => currentFilter = filter),
                      backgroundColor: isSelected ? const Color(0xFF1E88E5) : null,
                      labelStyle: TextStyle(color: isSelected ? Colors.white : null),
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 16),

            // Danh sách phòng
            Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.85,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                ),
                itemCount: filteredRooms.length,
                itemBuilder: (context, index) {
                  final room = filteredRooms[index];
                  return Card(
                    elevation: 3,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    child: InkWell(
                      onTap: () => _showRoomDetail(room),
                      borderRadius: BorderRadius.circular(16),
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('Phòng ${room.roomNumber}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                                Chip(
                                  label: Text(room.status, style: const TextStyle(fontSize: 12, color: Colors.white)),
                                  backgroundColor: room.statusColor,
                                  padding: EdgeInsets.zero,
                                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Text(room.type, style: const TextStyle(fontSize: 15)),
                            Text('${room.capacity} • Tầng ${room.floor}'),
                            const Spacer(),
                            Text(room.rent, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.green)),
                            const SizedBox(height: 4),
                            Text(room.tenant.isEmpty ? 'Chưa có người thuê' : room.tenant, style: const TextStyle(color: Colors.grey)),
                            const Divider(),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                IconButton(icon: const Icon(Icons.visibility), onPressed: () => _showRoomDetail(room), tooltip: 'Xem'),
                                IconButton(icon: const Icon(Icons.edit), onPressed: () => _showEditRoom(room), tooltip: 'Sửa'),
                                IconButton(icon: const Icon(Icons.delete, color: Colors.red), onPressed: () => _deleteRoom(room), tooltip: 'Xóa'),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddRoom,
        child: const Icon(Icons.add),
        tooltip: 'Thêm phòng mới',
      ),
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon, Color color) {
    return Container(
      width: 110,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 8)],
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 28),
          const SizedBox(height: 8),
          Text(value, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          Text(title, style: const TextStyle(fontSize: 13, color: Colors.grey)),
        ],
      ),
    );
  }
}