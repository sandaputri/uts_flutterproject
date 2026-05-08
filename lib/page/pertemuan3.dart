import 'package:flutter/material.dart';
import 'package:salomon_bottom_bar/salomon_bottom_bar.dart';

class Pertemuan3Page extends StatefulWidget {
  const Pertemuan3Page({super.key});

  @override
  State<Pertemuan3Page> createState() => _Pertemuan3PageState();
}

class _Pertemuan3PageState extends State<Pertemuan3Page> {
  final List<Widget> _page = [
    Container(color: const Color.fromARGB(255, 54, 216, 244)),
    Container(color: const Color.fromARGB(255, 14, 0, 92)),
    Container(color: Colors.blueGrey),
    Container(color: const Color.fromARGB(255, 255, 98, 221)),
    Container(color: Colors.greenAccent),
  ];

  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pertemuan 3'),
        backgroundColor: const Color.fromARGB(255, 245, 141, 217),
      ),
      body: _page[_currentIndex],
      bottomNavigationBar: SalomonBottomBar(
        currentIndex: _currentIndex,
        onTap: (i) => setState(() => _currentIndex = i),
        items: [
          SalomonBottomBarItem(
            icon: const Icon(Icons.home),
            title: const Text("Beranda"),
            selectedColor: Colors.red,
          ),
          SalomonBottomBarItem(
            icon: const Icon(Icons.calendar_month),
            title: const Text("Kalendar"),
            selectedColor: Colors.blueAccent,
          ),
          SalomonBottomBarItem(
            icon: const Icon(Icons.approval_rounded),
            title: const Text("Maps"),
            selectedColor: Colors.blueGrey,
          ),
          SalomonBottomBarItem(
            icon: const Icon(Icons.search),
            title: const Text('Search'),
            selectedColor: Colors.grey,
          ),
          SalomonBottomBarItem(
            icon: const Icon(Icons.person),
            title: const Text('Profile'),
            selectedColor: Colors.greenAccent,
          ),
        ],
      ),
    );
  }
}