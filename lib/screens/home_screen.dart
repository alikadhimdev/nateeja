import 'package:flutter/material.dart';
import 'package:nateeja/theme/theme_provider.dart';
import 'package:provider/provider.dart'; // Make sure you import the provider package

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("الصفحة الرئيسية"),
          Switch(
            value: themeProvider.themeMode == ThemeMode.light,
            onChanged: (value) => themeProvider.changeTheme(value),
          ),
        ],
      ),
    );
  }
}
