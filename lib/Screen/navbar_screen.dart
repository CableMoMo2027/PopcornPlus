import 'package:flutter/material.dart';

class NavbarScreen extends StatefulWidget {
  NavbarScreen({super.key});

  @override
  State<NavbarScreen> createState() => _NavbarScreenState();
}

class _NavbarScreenState extends State<NavbarScreen> {
@override
  Widget build(BuildContext context) {
    return Scaffold(
    body: Text('navbar screen'),

    bottomNavigationBar: BottomNavigationBar(
      backgroundColor: const Color.fromARGB(255, 189, 5, 5),
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: 'Home',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.search),
          label: 'Search',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.settings),
          label: 'Settings',
        ),
        ],
      ),
      );
    }
}