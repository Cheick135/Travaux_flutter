import 'package:flutter/material.dart';

class ScheduleScreen extends StatelessWidget {
  const ScheduleScreen({super.key});

  Widget courseBlock(BuildContext context, String title, String teacher, List<String> sessions) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Cours : $title', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              TextButton(
                style: TextButton.styleFrom(
                  foregroundColor: Colors.white,
                  backgroundColor: Colors.deepPurple,
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                ),
                onPressed: () {
                  Navigator.pushNamed(context, '/course');
                },
                child: const Text('voir +'),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text('Enseignant : $teacher', style: const TextStyle(fontSize: 14)),
          const SizedBox(height: 12),
          ...sessions.map((s) => Container(
            margin: const EdgeInsets.only(bottom: 8),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.deepPurple.shade50,
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(s, style: const TextStyle(fontSize: 14)),
          )),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final programmationMobile = [
      'Lundi, 22/09/2025  18H-21H  Salle 21B Annexe',
      'Lundi, 29/09/2025  18H-21H  Salle 21B Annexe',
      'Mardi, 30/09/2025  18H-21H  Salle 21B Annexe',
      'Mardi, 07/10/2025  18H-21H  Salle 21B Annexe',
      'Mercredi, 08/10/2025  18H-21H  Salle 21B Annexe',
    ];

    final entrepotDonnees = [
      'Jeudi, 25/09/2025  18H-21H  Salle 21B Annexe',
      'Vendredi, 26/09/2025  18H-21H  Salle 21B Annexe',
      'Samedi, 27/09/2025  18H-21H  Salle 21B Annexe',
      'Jeudi, 02/10/2025  18H-21H  Salle 21B Annexe',
      'Vendredi, 03/10/2025  18H-21H  Salle 21B Annexe',
      'Samedi, 04/10/2025  18H-21H  Salle 21B Annexe',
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
              const Text('Mon programme à la portée de main !', style: TextStyle(color: Colors.grey)),
              const SizedBox(height: 24),
              courseBlock(context, 'Programmation Mobile', 'Compaoré Moctar', programmationMobile),
              courseBlock(context, 'Entrepot de données', 'M. TOPAN Zackaria', entrepotDonnees),
            ],
          ),
        ),
      ),
    );
  }
}
