import 'package:flutter/material.dart';
import 'package:projectflutter/page/checkBox.dart';
import 'package:projectflutter/page/pertemuan1Page.dart';
import 'package:projectflutter/page/pertemuan2.dart';
import 'package:projectflutter/page/pertemuan3.dart';
import 'package:projectflutter/page/pertemuan4.dart';
import 'package:projectflutter/page/pertemuan5.dart';
import 'package:projectflutter/page/Pertemuan6Page.dart';
import 'package:projectflutter/page/pertemuan7.dart';

class BerandaPage extends StatelessWidget {
  const BerandaPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> menuItems = [
      {
        "title": "Pertemuan 1",
        "subtitle": "Pengenalan Android",
        "icon": Icons.phone_android,
        "color": const Color.fromARGB(255, 244, 127, 186),
        "page": const pertemuan1Page(),
      },
      {
        "title": "Pertemuan 2",
        "subtitle": "Widget & Button",
        "icon": Icons.account_circle,
        "color": const Color.fromARGB(255, 244, 127, 186),
        "page": const Pertemuan2Page(),
      },
      {
        "title": "Pertemuan 3",
        "subtitle": "Navigator, Activity & Intent",
        "icon": Icons.dashboard,
        "color": const Color.fromARGB(255, 244, 127, 186),
        "page": const Pertemuan3Page(),
      },
      {
        "title": "Pertemuan 4",
        "subtitle": "Toast & Alert Dialog",
        "icon": Icons.warning_amber_rounded,
        "color": const Color.fromARGB(255, 244, 127, 188),
        "page": const Pertemuan4Page(),
      },
      {
        "title": "Pertemuan 5",
        "subtitle": "ListView",
        "icon": Icons.auto_stories,
        "color": const Color.fromARGB(255, 244, 127, 188),
        "page": const Pertemuan5Page(),
      },
      {
        "title": "Pertemuan 6",
        "subtitle": "CheckBox",
        "icon": Icons.check_box,
        "color": const Color.fromARGB(255, 244, 127, 188),
        "page": const CheckboxPage(),
      },
      {
        "title": "Pertemuan 7",
        "subtitle": "Radio Button",
        "icon": Icons.radio_button_checked,
        "color": const Color.fromARGB(255, 244, 127, 188),
        "page": const Pertemuan7Page(),
      },
      {
        "title": "Pertemuan 8",
        "subtitle": "Coming Soon",
        "icon": Icons.lock,
        "color": Colors.grey,
        "page": null,
      },
    ];

    return Scaffold(
      appBar: AppBar(
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            bottom: Radius.circular(24),
          ),
        ),
        elevation: 0,
        backgroundColor: const Color(0xFFFF8CC3),
        centerTitle: true,
        title: const Text(
          'Dashboard 💖',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFFFFE4F0),
              Color(0xFFFFFFFF),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),

        child: Padding(
          padding: const EdgeInsets.all(16),
          child: GridView.builder(
            itemCount: menuItems.length,

            gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              childAspectRatio: 0.95,
            ),

            itemBuilder: (context, index) {
              final item = menuItems[index];

              return _buildMenuCard(
                context,
                title: item['title'],
                subtitle: item['subtitle'],
                icon: item['icon'],
                color: item['color'],

                onTap: () {
                  if (item['page'] != null) {
                    Future.delayed(
                      const Duration(milliseconds: 120),
                      () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => item['page'],
                          ),
                        );
                      },
                    );
                  } else {
                    showDialog(
                      context: context,
                      builder: (_) => AlertDialog(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        title: const Text("Oops 😅"),
                        content: const Text(
                          "Pertemuan 8 belum tersedia",
                        ),
                        actions: [
                          TextButton(
                            onPressed: () =>
                                Navigator.pop(context),
                            child: const Text("OK"),
                          ),
                        ],
                      ),
                    );
                  }
                },
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildMenuCard(
    BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.white.withOpacity(0.95),
      borderRadius: BorderRadius.circular(22),
      elevation: 6,
      shadowColor: Colors.pink.withOpacity(0.2),

      child: InkWell(
        borderRadius: BorderRadius.circular(22),
        onTap: onTap,

        child: Padding(
          padding: const EdgeInsets.all(18),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,

            children: [
              Container(
                padding: const EdgeInsets.all(16),

                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      color.withOpacity(0.25),
                      color.withOpacity(0.1),
                    ],
                  ),
                  shape: BoxShape.circle,
                ),

                child: Icon(
                  icon,
                  size: 38,
                  color: color,
                ),
              ),

              const SizedBox(height: 14),

              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 6),

              Text(
                subtitle,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[600],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}