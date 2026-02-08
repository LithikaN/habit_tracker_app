import 'package:flutter/material.dart';
import '../../services/auth_services.dart';
import '../../utils/styles.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _emailController = TextEditingController();
  final _answerController = TextEditingController();
  final _newPassController = TextEditingController();
  final _authService = AuthService();

  void _handleReset() async {
    bool success = await _authService.resetPassword(
      _emailController.text,
      _answerController.text,
      _newPassController.text,
    );

    if (success) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Password Updated!")));
      Navigator.pop(context);
    } else {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Wrong Email or Secret Word")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Recover Account")),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            TextField(controller: _emailController, decoration: AppDecorations.textFieldStyle("Email", Icons.email)),
            const SizedBox(height: 15),
            TextField(controller: _answerController, decoration: AppDecorations.textFieldStyle("Your Secret Word", Icons.vpn_key)),
            const SizedBox(height: 15),
            TextField(controller: _newPassController, obscureText: true, decoration: AppDecorations.textFieldStyle("New Password", Icons.lock_outline)),
            const SizedBox(height: 30),
            ElevatedButton(onPressed: _handleReset, child: const Text("Reset Password")),
          ],
        ),
      ),
    );
  }
}