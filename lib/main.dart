import 'package:atmann/screens/dashboard.dart';
import 'package:atmann/screens/home_screen.dart';
import 'package:atmann/screens/login_screen.dart';
import 'package:atmann/screens/find_healers_screen.dart';
import 'package:atmann/screens/pricing_screen.dart';
import 'package:atmann/screens/view_profile.dart';
import 'package:atmann/screens/widgets/atmann_scaffold.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Roboto',
        scaffoldBackgroundColor: const Color(0xFFF0F2F5),
      ),
      routes: {
        '/': (context) => LoginScreen(),
        '/login': (context) => LoginScreen(),
        '/home_screen': (context) => const AtmannScaffold(child: HomeScreen()),
        '/find_healers': (context) =>
            const AtmannScaffold(child: FindYourHealerScreen()),
        '/pricing_screen': (context) =>
            const AtmannScaffold(child: PricingScreen()),
        '/view_profile': (context) => ViewProfile(),
        '/dashboard': (context) =>
            const AtmannScaffold(child: DashboardScreen()),
      },
    );
  }
}
