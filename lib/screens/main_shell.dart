import 'package:flutter/material.dart';
import 'package:hellobajar/screens/main/home/home_screen.dart';
import 'package:hellobajar/screens/main/collections/collections_screen.dart';
import 'package:hellobajar/screens/main/cart/cart_screen.dart';
import 'package:hellobajar/screens/main/profile/profile_screen.dart';
import 'package:hellobajar/screens/main/vendorlist/vendorlist_screen.dart';
import 'package:hellobajar/widgets/app_bottom_nav.dart';

class MainShellScreen extends StatefulWidget {
  const MainShellScreen({super.key});

  @override
  State<MainShellScreen> createState() => _MainShellScreenState();
}

class _MainShellScreenState extends State<MainShellScreen> {
  int _index = 0;

  final List<Widget> _tabs = const [
    HomeScreen(),
    CollectionsScreen(),
    VendorlistScreen(),
    CartScreen(),       
    ProfileScreen(),    
  ];

  void _onTap(int value) async {
    setState(() => _index = value);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
     
      body: IndexedStack(
        index: _index,
        children: _tabs,
      ),
      bottomNavigationBar: AppBottomNav(currentIndex: _index, onTap: _onTap),
    );
  }
}


