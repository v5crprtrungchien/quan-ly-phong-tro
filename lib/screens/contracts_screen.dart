import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'tenants_screen.dart';   // Import đúng Tenant từ tenants_screen.dart

// Callback để truyền người thuê
typedef TenantCallback = void Function(Tenant tenant);

class Contract {
  final String id;
  final String roomNumber;
  final String tenantName;
  final String phone;
  final DateTime startDate;
  final DateTime endDate;
  final String rentAmount;
  final String deposit;
  final String status;

  Contract({
    required this.id,
    required this.roomNumber,
    required this.tenantName,
    required this.phone,
    required this.startDate,
    required this.endDate,
    required this.rentAmount,
    required this.deposit,
    required this.status,
  });
}

class ContractsScreen extends StatefulWidget {
  final TenantCallback? onTenantAdded;

  const ContractsScreen({super.key, this.onTenantAdded});

  @override
  State<ContractsScreen> createState() => _ContractsScreenState();
}

class _ContractsScreenState extends State<ContractsScreen> {
  List<Contract> contracts = [];

  String currentFilter = 'Tất cả';

  List<Contract> get filteredContracts {
    if (currentFilter == 'Tất cả') return contracts;
    return contracts.where((c) => c.status == currentFilter).toList();
  }

  void _showAddContract() {
    final tenantNameCtrl = TextEditingController();
    final phoneCtrl = TextEditingController();
    final rentCtrl = TextEditingController();
    final depositCtrl = TextEditingController();

    String selectedRoom = '101';
    DateTime startDate = DateTime.now();
    DateTime endDate = DateTime.now().add(const Duration(days: 365));
    bool hasDeposit = true;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Container(
              height: MediaQuery.of(context).size.height * 0.88,
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              ),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: const BoxDecoration(
                      color: Color(0xFF1E88E5),
                      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Thêm Hợp Đồng', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text('Hủy', style: TextStyle(color: Colors.white)),
                        ),
                      ],
                    ),
                  ),

                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Phòng', style: TextStyle(fontWeight: FontWeight.bold)),
                          const SizedBox(height: 8),
                          DropdownButtonFormField<String>(
                            value: selectedRoom,
                            decoration: const InputDecoration(border: OutlineInputBorder()),
                            items: ['101', '102', '103', '201', '202', '301', '302']
                                .map((room) => DropdownMenuItem(value: room, child: Text('Phòng $room')))
                                .toList(),
                            onChanged: (value) => setModalState(() => selectedRoom = value!),
                          ),
                          const SizedBox(height: 16),

                          const Text('Họ và tên người thuê', style: TextStyle(fontWeight: FontWeight.bold)),
                          const SizedBox(height: 8),
                          TextField(
                            controller: tenantNameCtrl,
                            decoration: const InputDecoration(border: OutlineInputBorder(), hintText: 'Nguyễn Văn A'),
                          ),
                          const SizedBox(height: 16),

                          const Text('Số điện thoại', style: TextStyle(fontWeight: FontWeight.bold)),
                          const SizedBox(height: 8),
                          TextField(
                            controller: phoneCtrl,
                            decoration: const InputDecoration(border: OutlineInputBorder(), hintText: '0123456789'),
                            keyboardType: TextInputType.phone,
                          ),
                          const SizedBox(height: 16),

                          Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text('Ngày bắt đầu', style: TextStyle(fontWeight: FontWeight.bold)),
                                    const SizedBox(height: 8),
                                    InkWell(
                                      onTap: () async {
                                        final picked = await showDatePicker(
                                          context: context,
                                          initialDate: startDate,
                                          firstDate: DateTime(2025),
                                          lastDate: DateTime(2030),
                                        );
                                        if (picked != null) setModalState(() => startDate = picked);
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.all(12),
                                        decoration: BoxDecoration(border: Border.all(color: Colors.grey), borderRadius: BorderRadius.circular(8)),
                                        child: Text(DateFormat('dd/MM/yyyy').format(startDate)),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text('Ngày kết thúc', style: TextStyle(fontWeight: FontWeight.bold)),
                                    const SizedBox(height: 8),
                                    InkWell(
                                      onTap: () async {
                                        final picked = await showDatePicker(
                                          context: context,
                                          initialDate: endDate,
                                          firstDate: DateTime(2025),
                                          lastDate: DateTime(2030),
                                        );
                                        if (picked != null) setModalState(() => endDate = picked);
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.all(12),
                                        decoration: BoxDecoration(border: Border.all(color: Colors.grey), borderRadius: BorderRadius.circular(8)),
                                        child: Text(DateFormat('dd/MM/yyyy').format(endDate)),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),

                          const Text('Giá thuê (VNĐ/tháng)', style: TextStyle(fontWeight: FontWeight.bold)),
                          const SizedBox(height: 8),
                          TextField(
                            controller: rentCtrl,
                            decoration: const InputDecoration(border: OutlineInputBorder(), hintText: '5.000.000'),
                            keyboardType: TextInputType.number,
                          ),
                          const SizedBox(height: 16),

                          const Text('Tiền cọc (VNĐ)', style: TextStyle(fontWeight: FontWeight.bold)),
                          const SizedBox(height: 8),
                          TextField(
                            controller: depositCtrl,
                            decoration: const InputDecoration(border: OutlineInputBorder(), hintText: '5.000.000'),
                            keyboardType: TextInputType.number,
                          ),
                          const SizedBox(height: 16),

                          CheckboxListTile(
                            title: const Text('Đã thu đủ tiền cọc'),
                            value: hasDeposit,
                            onChanged: (value) => setModalState(() => hasDeposit = value ?? false),
                            contentPadding: EdgeInsets.zero,
                          ),
                        ],
                      ),
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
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
                              if (tenantNameCtrl.text.isEmpty || phoneCtrl.text.isEmpty) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(content: Text('Vui lòng nhập đầy đủ tên và số điện thoại')),
                                );
                                return;
                              }

                              final newContract = Contract(
                                id: DateTime.now().millisecondsSinceEpoch.toString(),
                                roomNumber: selectedRoom,
                                tenantName: tenantNameCtrl.text,
                                phone: phoneCtrl.text,
                                startDate: startDate,
                                endDate: endDate,
                                rentAmount: rentCtrl.text.isEmpty ? '5.000.000' : rentCtrl.text,
                                deposit: depositCtrl.text.isEmpty ? '5.000.000' : depositCtrl.text,
                                status: 'Còn hạn',
                              );

                              // Tạo Tenant và truyền về
                              final newTenant = Tenant(
                                id: DateTime.now().millisecondsSinceEpoch.toString(),
                                roomNumber: selectedRoom,
                                name: tenantNameCtrl.text,
                                phone: phoneCtrl.text,
                                deposit: depositCtrl.text.isEmpty ? '5.000.000' : depositCtrl.text,
                                contractStart: startDate,
                                contractEnd: endDate,
                              );

                              widget.onTenantAdded?.call(newTenant);

                              setState(() => contracts.add(newContract));
                              Navigator.pop(context);

                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('Đã tạo hợp đồng và thêm người thuê thành công!'), backgroundColor: Colors.green),
                              );
                            },
                            child: const Text('Lưu hợp đồng'),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: ['Tất cả', 'Còn hạn', 'Sắp hết hạn', 'Hết hạn'].map((filter) {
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
            Expanded(
              child: filteredContracts.isEmpty
                  ? const Center(child: Text('Chưa có hợp đồng nào'))
                  : ListView.builder(
                itemCount: filteredContracts.length,
                itemBuilder: (context, index) {
                  final c = filteredContracts[index];
                  return Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    child: ListTile(
                      title: Text('Phòng ${c.roomNumber} - ${c.tenantName}'),
                      subtitle: Text('${DateFormat('dd/MM/yyyy').format(c.startDate)} → ${DateFormat('dd/MM/yyyy').format(c.endDate)}'),
                      trailing: Text('${c.rentAmount} VNĐ', style: const TextStyle(fontWeight: FontWeight.bold)),
                      onTap: () => _showContractDetail(c),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddContract,
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showContractDetail(Contract contract) {
    showModalBottomSheet(
      context: context,
      builder: (context) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Hợp đồng phòng ${contract.roomNumber}', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            Text('Người thuê: ${contract.tenantName}'),
            Text('SĐT: ${contract.phone}'),
            Text('Thời hạn: ${DateFormat('dd/MM/yyyy').format(contract.startDate)} - ${DateFormat('dd/MM/yyyy').format(contract.endDate)}'),
            Text('Giá thuê: ${contract.rentAmount} VNĐ/tháng'),
            Text('Tiền cọc: ${contract.deposit} VNĐ'),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: () => Navigator.pop(context), child: const Text('Đóng')),
          ],
        ),
      ),
    );
  }
}