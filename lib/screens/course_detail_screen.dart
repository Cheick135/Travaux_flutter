import 'package:flutter/material.dart';

class CourseDetailScreen extends StatelessWidget {
  const CourseDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final contenu = [
      'Systèmes d\'exploitations mobiles',
      'Design des applications mobiles',
      'Langage Dart',
      'Installation de l\'environnement Flutter',
      'Notions de pages en Flutter',
      'Projet Flutter',
    ];

    final sessions = [
      'Lundi, 22/09/2025  18H-21H  Salle 21B Annexe',
      'Mardi, 23/09/2025  18H-21H  Salle 21B Annexe',
      'Mercredi, 24/09/2025  18H-21H  Salle 21B Annexe',
      'Lundi, 29/09/2025  18H-21H  Salle 21B Annexe',
      'Mardi, 30/09/2025  18H-21H  Salle 21B Annexe',
      'Mercredi, 01/10/2025  18H-21H  Salle 21B Annexe',
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: Container(
        height: 40,
        color: Colors.black,
        alignment: Alignment.center,
        child: const Text('auben@2025', style: TextStyle(color: Colors.white)),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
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
              const Text('Mon emploi du temps', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              const Text('Détails : Programmation Mobile', style: TextStyle(color: Colors.grey)),
              const SizedBox(height: 24),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text('Enseignant : Compaoré Moctar', style: TextStyle(fontWeight: FontWeight.bold)),
                    SizedBox(height: 4),
                    Text('Téléphone : 70485044'),
                    Text('Email : moctar.compaore@gmail.com'),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              const Text('Contenu :', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              ...contenu.map((item) => Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Text('• $item', style: const TextStyle(fontSize: 14)),
              )),
              const SizedBox(height: 24),
              const Text('Volume horaire : 20 Heures', style: TextStyle(fontSize: 14)),
              const SizedBox(height: 24),
              const Text('Programmation :', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              ...sessions.map((s) => Container(
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.deepPurple.shade100,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(s, style: const TextStyle(color: Colors.black)),
              )),
            ],
          ),
        ),
      ),
    );
  }
}
