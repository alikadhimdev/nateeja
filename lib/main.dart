import 'package:flutter/material.dart';
import 'package:nateeja/screens/tabs_screen.dart';
import 'package:nateeja/theme/app_mode.dart';
import 'package:nateeja/theme/theme_provider.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => ThemeProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: Provider.of<ThemeProvider>(context).themeMode,
      initialRoute: TabsScreen.screenRout,
      routes: {TabsScreen.screenRout: (context) => TabsScreen()},
    );
  }
}
