import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _email = TextEditingController();
  final _pw = TextEditingController();
  final FirebaseAuth _auth = FirebaseAuth.instance;

  String? emailError;
  String? passError;

  Future<void> _register() async {
    setState(() {
      emailError = null;
      passError = null;
    });

    try {
      await _auth.createUserWithEmailAndPassword(
        email: _email.text.trim(),
        password: _pw.text.trim(),
      );

      await FirebaseAuth.instance.signOut();

      if (context.mounted) {
        Navigator.pop(context);
      }
    } on FirebaseAuthException catch (e) {
      if (e.code == "email-already-in-use") {
        setState(() => emailError = "Email sudah terdaftar");
      }
      if (e.code == "weak-password") {
        setState(() => passError = "Password minimal 6 karakter");
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Registrasi")),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(30),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextField(
                controller: _email,
                decoration: InputDecoration(
                  labelText: "Email",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  errorText: emailError,
                ),
              ),

              const SizedBox(height: 15),

              TextField(
                controller: _pw,
                obscureText: true,
                decoration: InputDecoration(
                  labelText: "Password",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  errorText: passError,
                ),
              ),

              const SizedBox(height: 25),

              ElevatedButton(
                onPressed: _register,
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 48),
                ),
                child: const Text("Daftar"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
