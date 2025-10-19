import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../db/database_helper.dart';
import '../models/user.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmController = TextEditingController();
  final dateController = TextEditingController();
  DateTime? selectedDate;
  bool emailAlreadyUsed = false;
  bool showPassword = false;
  bool showConfirm = false;

  bool isValidEmail(String email) {
    final regex = RegExp(r'^[\w.-]+@[\w.-]+\.\w+$');
    return regex.hasMatch(email);
  }

  bool isStrongPassword(String password) {
    final hasUpper = password.contains(RegExp(r'[A-Z]'));
    final hasDigit = password.contains(RegExp(r'\d'));
    return password.length >= 6 && hasUpper && hasDigit;
  }

  bool isUnder15YearsOld(DateTime date) {
    final now = DateTime.now();
    final age = now.year - date.year - ((now.month < date.month || (now.month == date.month && now.day < date.day)) ? 1 : 0);
    return age <= 15;
  }

  void pickDate() async {
    final now = DateTime.now();
    final firstDate = DateTime(now.year - 15);
    final lastDate = now;

    final picked = await showDatePicker(
      context: context,
      initialDate: firstDate,
      firstDate: firstDate,
      lastDate: lastDate,
    );

    if (picked != null) {
      setState(() {
        selectedDate = picked;
        dateController.text = DateFormat('dd/MM/yyyy').format(picked);
      });
    }
  }

  void register() async {
    final email = emailController.text.trim();
    final exists = await DatabaseHelper.instance.emailExists(email);

    if (!mounted) return;

    setState(() {
      emailAlreadyUsed = exists;
    });

    if (!formKey.currentState!.validate()) {
      if (emailAlreadyUsed) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Cet email est déjà utilisé. Veuillez en choisir un autre.'),
            backgroundColor: Colors.red,
            duration: Duration(seconds: 3),
          ),
        );
      }
      return;
    }

    final user = User(
      username: nameController.text.trim(),
      email: email,
      password: passwordController.text.trim(),
      dateNaissance: dateController.text.trim(),
    );

    await DatabaseHelper.instance.insertUser(user);

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Compte créé avec succès. Vous pouvez maintenant vous connecter.'),
        backgroundColor: Colors.green,
        duration: Duration(seconds: 3),
      ),
    );

    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        Navigator.pushReplacementNamed(context, '/');
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final baseStyle = const TextStyle(fontSize: 14);
    final linkStyle = const TextStyle(color: Colors.blue, fontSize: 14);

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
              const SizedBox(height: 40),
              const Text('Créer un compte', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('j’ai un compte ? ', style: baseStyle),
                    GestureDetector(
                      onTap: () => Navigator.pushReplacementNamed(context, '/'),
                      child: Text('je me connecte ici', style: linkStyle),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 40),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Form(
                  key: formKey,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  child: Column(
                    children: [
                      TextFormField(
                        controller: nameController,
                        decoration: const InputDecoration(labelText: 'NOM'),
                        validator: (value) => value == null || value.isEmpty ? 'Champ requis' : null,
                      ),
                      const SizedBox(height: 20),
                      TextFormField(
                        controller: emailController,
                        decoration: const InputDecoration(labelText: 'EMAIL'),
                        validator: (value) {
                          if (value == null || value.isEmpty) return 'Champ requis';
                          if (!isValidEmail(value)) return 'Email invalide';
                          if (emailAlreadyUsed) return 'Email déjà utilisé';
                          return null;
                        },
                        onChanged: (_) {
                          if (emailAlreadyUsed) {
                            setState(() {
                              emailAlreadyUsed = false;
                            });
                          }
                        },
                      ),
                      const SizedBox(height: 20),
                      TextFormField(
                        controller: passwordController,
                        obscureText: !showPassword,
                        decoration: InputDecoration(
                          labelText: 'MOT DE PASSE',
                          suffixIcon: IconButton(
                            icon: Icon(showPassword ? Icons.visibility : Icons.visibility_off),
                            onPressed: () => setState(() => showPassword = !showPassword),
                          ),
                        ),
                        validator: (value) =>
                        value == null || value.isEmpty
                            ? 'Champ requis'
                            : !isStrongPassword(value)
                            ? 'Min 6 caractères, 1 majuscule, 1 chiffre'
                            : null,
                      ),
                      const SizedBox(height: 20),
                      TextFormField(
                        controller: confirmController,
                        obscureText: !showConfirm,
                        decoration: InputDecoration(
                          labelText: 'CONFIRMER LE MOT DE PASSE',
                          suffixIcon: IconButton(
                            icon: Icon(showConfirm ? Icons.visibility : Icons.visibility_off),
                            onPressed: () => setState(() => showConfirm = !showConfirm),
                          ),
                        ),
                        validator: (value) =>
                        value != passwordController.text ? 'Les mots de passe ne correspondent pas' : null,
                      ),
                      const SizedBox(height: 20),
                      TextFormField(
                        controller: dateController,
                        readOnly: true,
                        onTap: pickDate,
                        decoration: const InputDecoration(
                          labelText: 'DATE DE NAISSANCE',
                          suffixIcon: Icon(Icons.calendar_today),
                        ),
                        validator: (value) =>
                        selectedDate == null
                            ? 'Champ requis'
                            : !isUnder15YearsOld(selectedDate!)
                            ? 'Vous devez avoir 15 ans ou moins'
                            : null,
                      ),
                      const SizedBox(height: 30),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.deepPurple,
                          minimumSize: const Size(double.infinity, 50),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                        ),
                        onPressed: () {
                          register();
                        },
                        child: const Text('Créer', style: TextStyle(color: Colors.white)),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
