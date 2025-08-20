import 'package:flutter/material.dart';
import 'package:nateeja/screens/login_screen.dart';
import 'package:nateeja/screens/match_details_screen.dart';
import 'package:nateeja/screens/tabs_screen.dart';
import 'package:nateeja/theme/app_mode.dart';
import 'package:nateeja/theme/theme_provider.dart';
import 'package:provider/provider.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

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
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: Provider.of<ThemeProvider>(context).themeMode,
      locale: const Locale("ar", "SA"),
      supportedLocales: const [Locale("ar", "SA"), Locale("en", "US")],
      localizationsDelegates: [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],

      initialRoute: TabsScreen.screenRouter,
      routes: {
        TabsScreen.screenRouter: (context) => TabsScreen(),
        LoginScreen.screenRouter: (context) => LoginScreen(),
        MatchDetailsScreen.screenRouter: (context) => MatchDetailsScreen(),
      },
    );
  }
}
