import 'package:flutter/material.dart';
import 'package:nateeja/screens/home/today.dart';
import 'package:nateeja/screens/home/tomorrow.dart';
import 'package:nateeja/screens/home/yesterday.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          toolbarHeight: 0,
          bottom: const TabBar(
            tabs: [
              Tab(text: "الامس"),
              Tab(text: "اليوم"),
              Tab(text: "الغد"),
            ],
          ),
        ),
        body: const TabBarView(children: [Yesterday(), Today(), Tomorrow()]),
      ),
    );
  }
}
