import 'package:flutter/material.dart';
import 'package:test_task/app/features/admin_panel/presentation/screen/admin_screen.dart';
import 'package:test_task/app/features/purchase_history/presentation/screen/purchase_history_screen.dart';
import 'package:test_task/app/features/shop/presentation/screen/shop_screen.dart';

// final _screens = [
//   AdminScreen(),
//   ProductScreen(),
//   PurchaseScreen(),
// ];

class RouteScreen extends StatefulWidget {
  const RouteScreen({super.key});

  @override
  State<RouteScreen> createState() => _RouteScreenState();
}

class _RouteScreenState extends State<RouteScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (value) {
          setState(() {
            _currentIndex = value;
          });
        },
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.admin_panel_settings),
            label: 'Админ панель',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.shopify), label: 'Магазин'),
          BottomNavigationBarItem(
            icon: Icon(Icons.history),
            label: 'История покупок',
          ),
        ],
      ),
      body: SafeArea(
        child: IndexedStack(
          index: _currentIndex,
          children: [AdminScreen(), ShopScreen(), PurchaseHistoryScreen()],
        ),
      ),
    );
  }
}
