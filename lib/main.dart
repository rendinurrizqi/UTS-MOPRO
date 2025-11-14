import 'package:flutter/material.dart';
import 'pages/landing_page.dart';
import 'pages/login_page.dart';
import 'pages/home_page.dart';
import 'pages/search_page.dart';
import 'pages/posting_page.dart';
import 'pages/account_page.dart';
import 'pages/my_account_page.dart';
import 'pages/profile_page.dart';

void main() {
  runApp(const MinteresApp());
}

class MinteresApp extends StatelessWidget {
  const MinteresApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Minteres',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.white,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.grey),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const LandingPage(),
        '/login': (context) => const LoginPage(),
        '/home': (context) => const HomePage(),
        '/search': (context) => const SearchPage(),
        '/posting': (context) => const PostingPage(),
        '/account': (context) => const AccountPage(),
        '/my-account': (context) => const MyAccountPage(),
        '/profile': (context) => const ProfilePage(),
      },
    );
  }
}
