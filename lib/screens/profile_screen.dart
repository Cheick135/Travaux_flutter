import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: Container(
        height: 40,
        color: Colors.black,
        alignment: Alignment.center,
        child: const Text('auben@2025', style: TextStyle(color: Colors.white)),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              color: Colors.deepPurple.shade400,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Image.asset('assets/images/logo.png', height: 60),
                  const Icon(Icons.menu, size: 28, color: Colors.white),
                ],
              ),
            ),
            Container(height: 4, color: Colors.red),
            const SizedBox(height: 24),
            const Text('Mon compte', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 24),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Nom : Traoré'),
                  Text('Email : traore@mobileapp.auben.bf'),
                  Text('Date de naissance : 01/01/2000'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
