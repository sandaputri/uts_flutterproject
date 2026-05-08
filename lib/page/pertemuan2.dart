import 'package:flutter/material.dart';

class Pertemuan2Page extends StatefulWidget {
  const Pertemuan2Page({super.key});

  @override
  State<Pertemuan2Page> createState() => _Pertemuan2PageState();
}

class _Pertemuan2PageState extends State<Pertemuan2Page> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pertemuan 2'),
        backgroundColor: const Color.fromARGB(255, 255, 78, 211),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.account_circle,
              size: 100,
              color: Color.fromARGB(255, 255, 114, 210),
            ),
            const SizedBox(height: 10),
            const Text(
              'Hello, Jhon Doe',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Halo ada apa!')),
                );
              },
              child: const Text('Click Me'),
            ),
          ],
        ),
      ),
    );
  }
}