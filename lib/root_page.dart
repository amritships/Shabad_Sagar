import 'package:flutter/material.dart';
import 'package:shabadsagar_app/Pages/home_page.dart';
import 'package:shabadsagar_app/Pages/studio_page.dart';
import 'package:shabadsagar_app/Pages/profile_page.dart';

class RootPage extends StatefulWidget {
  final int startIndex;

  const RootPage({super.key, this.startIndex = 0});

  @override
  State<RootPage> createState() => _RootPageState();
}

class _RootPageState extends State<RootPage> {
  late int _currentIndex;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.startIndex;
  }

  final List<Widget> _pages = [
    HomePage(),
    StudioPage(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: NavigationBar(
        height: 70,
        selectedIndex: _currentIndex,
        onDestinationSelected: (i) {
          setState(() => _currentIndex = i);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          NavigationDestination(
            icon: Icon(Icons.settings_voice),
            label: "Studio",
          ),
          NavigationDestination(
            icon: Icon(Icons.person),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}
