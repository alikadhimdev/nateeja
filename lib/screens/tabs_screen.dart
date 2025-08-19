import 'package:flutter/material.dart';
import 'package:nateeja/screens/home_screen.dart';
import 'package:nateeja/screens/league_screen.dart';
import 'package:nateeja/screens/settings_screen.dart';

class TabsScreen extends StatefulWidget {
  const TabsScreen({super.key});
  static String screenRout = "/tabs";

  @override
  State<TabsScreen> createState() => _TabsScreenState();
}

class _TabsScreenState extends State<TabsScreen> {
  final List<Map<String, dynamic>> _screens = [
    {"screen": HomeScreen(), "title": "الرئيسية"},
    {"screen": LeagueScreen(), "title": "البطولات"},
    {"screen": SettingsScreen(), "title": "الاعدادات"},
  ];

  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_screens[_currentIndex]["title"])),
      body: _screens[_currentIndex]["screen"],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (value) {
          setState(() {
            _currentIndex = value;
          });
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "الرئيسية"),
          BottomNavigationBarItem(icon: Icon(Icons.people), label: "البطولات"),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: "الاعدادات",
          ),
        ],
      ),
    );
  }
}
