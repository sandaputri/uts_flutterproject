import 'package:flutter/material.dart';

class pertemuan1Page extends StatelessWidget {
  const pertemuan1Page({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pertemuan 1'),
        backgroundColor: const Color.fromARGB(255, 249, 159, 189),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // gambar
              Image.asset(
                'assets/android.png', 
                width: 200,
                height: 200,
              ),

              const SizedBox(height: 20),

              // text
              const Text(
                'Android merupakan sistem operasi open-source berbasis Linux yang mengelola Hardware pada perangkat. 2003 - Android Inc, didirikan di Palo Alto, California, oleh Andy Rubin, Rick Miner, Nick Sears dan Chris White 2005 - Google mengakuisisi Android Inc, menjadikannya anak perusahaan Google 2007 - Open Handset Alliance (OHA) dibentuk, dan Android diumumkan ke publik sebagai sistem operasi open-source 2008 - Versi komersial pertama Android 1.0 dirilis bersama ponsel pertama T-mobile G1 (HTC Dream) Perkembangan - Android terus berkembang dengan pembaruan signifikan, mulai dari veri 1.5 (Cupcake) hingga versi modern (termasuk penamaan alfabetis yang ikonik) yang menawarkan peningkatan antarmuka dan fitur.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}