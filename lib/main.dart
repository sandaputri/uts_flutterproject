import 'package:flutter/material.dart';
import 'package:projectflutter/page/beranda_page.dart';
import 'package:projectflutter/page/profile_page.dart';
import 'package:projectflutter/page/pertemuan6page.dart';
import 'package:salomon_bottom_bar/salomon_bottom_bar.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final List<Widget> _page = [
    const BerandaPage(),
    const ProfilePage(),
    const Pertemuan6Page(),
  ];

  int currentPage = 0;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      // 💅 theme pink
      theme: ThemeData(
        primaryColor: const Color(0xFFFF8CC3),
        scaffoldBackgroundColor: const Color(0xFFFFF0F6),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFFF8CC3),
          foregroundColor: Colors.white,
        ),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFFF8CC3),
        ),
      ),

      home: Scaffold(
        body: _page[currentPage],

        bottomNavigationBar: SalomonBottomBar(
          currentIndex: currentPage,
          onTap: (i) => setState(() => currentPage = i),

          items: [
            /// 💖 Beranda
            SalomonBottomBarItem(
              icon: const Icon(Icons.home),
              title: const Text("Beranda"),
              selectedColor: const Color(0xFFFF8CC3),
            ),

            /// 💖 Profile
            SalomonBottomBarItem(
              icon: const Icon(Icons.person),
              title: const Text("Profile"),
              selectedColor: const Color(0xFFFF6FAF),
            ),
          ],
        ),
      ),
    );
  }
}