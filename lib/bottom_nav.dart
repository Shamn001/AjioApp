import 'package:ajio/account.dart';
import 'package:ajio/catogory.dart';
import 'package:ajio/explore.dart';
import 'package:ajio/home.dart';
import 'package:flutter/material.dart';

class BottomNav extends StatefulWidget {
  const BottomNav({super.key});

  @override
  State<BottomNav> createState() => _BottomNavState();
}

class _BottomNavState extends State<BottomNav> {
  int _currentIndex = 0;
  final List<Widget> _screen =[
    HomeScreen(),
    Explore(),
    Catogory(),
    Account()
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screen[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Colors.black,
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex=index),
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: ImageIcon(AssetImage('assets/slogo.png')),label: 'home'),
          BottomNavigationBarItem(icon: ImageIcon(AssetImage('assets/store.png')),label: 'Explore'),
          BottomNavigationBarItem(icon: ImageIcon(AssetImage('assets/categories.png')),label: 'Categories'),
          BottomNavigationBarItem(icon: ImageIcon(AssetImage('assets/accounts.png')),label: 'Account')
        ],
        elevation: 2,
        ),
    );
  }
}