import 'package:flutter/material.dart';
import 'package:test_task/app/router/route_screen.dart';

class ShopApp extends StatelessWidget {
  const ShopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: RouteScreen());
  }
}
