import 'package:flutter/material.dart';
import 'rooms_screen.dart';
import 'finance_screen.dart';
import 'contracts_screen.dart';
import 'reports_screen.dart';
import 'tenants_screen.dart';        // Import TenantsScreen
import 'settings_screen.dart';
import 'about_screen.dart';
import 'login_screen.dart';

class BottomNavScreen extends StatefulWidget {
  final VoidCallback toggleTheme;
  const BottomNavScreen({super.key, required this.toggleTheme});

  @override
  State<BottomNavScreen> createState() => _BottomNavScreenState();
}

class _BottomNavScreenState extends State<BottomNavScreen> {
  int _currentIndex = 0;

  // GlobalKey sử dụng public State
  final GlobalKey<TenantsScreenState> _tenantsKey = GlobalKey<TenantsScreenState>();

  late final List<Widget> _screens;

  final List<String> _titles = [
    'Phòng trọ',
    'Tài chính',
    'Hợp đồng',
    'Báo cáo',
    'Người thuê',
  ];

  @override
  void initState() {
    super.initState();

    _screens = [
      const RoomsScreen(),
      const FinanceScreen(),
      ContractsScreen(
        onTenantAdded: (tenant) {
          _tenantsKey.currentState?.addTenant(tenant);
        },
      ),
      const ReportsScreen(),
      TenantsScreen(key: _tenantsKey),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_titles[_currentIndex]),
        backgroundColor: const Color(0xFF1E88E5),
        foregroundColor: Colors.white,
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Color(0xFF1E88E5)),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.home_work, size: 80, color: Colors.white),
                  Text('Quản Lý Phòng Trọ', style: TextStyle(color: Colors.white, fontSize: 24)),
                ],
              ),
            ),
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text('Cài đặt'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => SettingsScreen(toggleTheme: widget.toggleTheme)),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.info),
              title: const Text('Về ứng dụng'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(context, MaterialPageRoute(builder: (_) => const AboutScreen()));
              },
            ),
            ListTile(
              leading: const Icon(Icons.share),
              title: const Text('Chia sẻ ứng dụng'),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Đã copy link chia sẻ!')));
              },
            ),
            ListTile(
              leading: const Icon(Icons.support_agent),
              title: const Text('Hỗ trợ'),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Đang kết nối hỗ trợ...')));
              },
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text('Đăng xuất'),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => LoginScreen(toggleTheme: widget.toggleTheme)),
                      (route) => false,
                );
              },
            ),
          ],
        ),
      ),
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        selectedItemColor: const Color(0xFF1E88E5),
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.apartment), label: 'Phòng'),
          BottomNavigationBarItem(icon: Icon(Icons.attach_money), label: 'Tài chính'),
          BottomNavigationBarItem(icon: Icon(Icons.description), label: 'Hợp đồng'),
          BottomNavigationBarItem(icon: Icon(Icons.analytics), label: 'Báo cáo'),
          BottomNavigationBarItem(icon: Icon(Icons.people), label: 'Người thuê'),
        ],
      ),
    );
  }
}