import 'package:flutter/material.dart';
import 'package:skillswap_app/services/api_service.dart';
import 'skills_screen.dart';

class LoginScreen extends StatefulWidget {
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final email = TextEditingController();
  final pass = TextEditingController();
  final api = ApiService();
  bool loading = false;
  String? error;

  void login() async {
    if (email.text.isEmpty || pass.text.isEmpty) {
      setState(() => error = "Please fill all fields");
      return;
    }

    setState(() {
      loading = true;
      error = null;
    });

    final ok = await api.login(email.text, pass.text);
    setState(() => loading = false);

    if (ok) {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => SkillsScreen()));
    } else {
      setState(() => error = "Invalid credentials");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 600),
          curve: Curves.easeOutBack,
          padding: const EdgeInsets.all(24),
          margin: const EdgeInsets.symmetric(horizontal: 24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
            boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 12)],
          ),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            const Icon(Icons.swap_horiz, size: 60, color: Colors.deepPurple),
            const SizedBox(height: 8),
            const Text("SkillSwap", style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
            const SizedBox(height: 24),
            TextField(controller: email, decoration: const InputDecoration(labelText: "Email", prefixIcon: Icon(Icons.email))),
            const SizedBox(height: 12),
            TextField(controller: pass, obscureText: true, decoration: const InputDecoration(labelText: "Password", prefixIcon: Icon(Icons.lock))),
            const SizedBox(height: 16),
            if (error != null) Text(error!, style: const TextStyle(color: Colors.red)),
            const SizedBox(height: 8),
            loading
                ? const CircularProgressIndicator()
                : ElevatedButton.icon(onPressed: login, icon: const Icon(Icons.login), label: const Text("Login")),
          ]),
        ),
      ),
    );
  }
}
