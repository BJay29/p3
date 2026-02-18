import 'package:flutter/material.dart';
import '../services/authservice.dart';

class Register extends StatefulWidget {
  const Register({super.key});

  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  final usernameCtrl = TextEditingController();
  final passwordCtrl = TextEditingController();

  bool loading = false;
  String msg = "";

  void register() async {
    setState(() {
      loading = true;
      msg = "";
    });

    bool success = await AuthService.register(
      usernameCtrl.text,
      passwordCtrl.text,
    );

    setState(() => loading = false);

    if (success) {
      setState(() => msg = "Registered successfully!");
      // ignore: use_build_context_synchronously
      Navigator.pop(context);
    } else {
      setState(() => msg = "Registration failed");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Register")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: usernameCtrl,
              decoration: const InputDecoration(labelText: "Username"),
            ),
            TextField(
              controller: passwordCtrl,
              obscureText: true,
              decoration: const InputDecoration(labelText: "Password"),
            ),
            const SizedBox(height: 20),
            if (msg.isNotEmpty)
              Text(msg, style: const TextStyle(color: Colors.green)),
            ElevatedButton(
              onPressed: loading ? null : register,
              child: loading
                  ? const CircularProgressIndicator()
                  : const Text("Register"),
            ),
          ],
        ),
      ),
    );
  }
}