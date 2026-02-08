import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  void _login() {
    final name = _nameController.text.trim();
    final email = _emailController.text.trim();
    final password = _passwordController.text.trim();

    if (name.isNotEmpty && email.isNotEmpty && password.isNotEmpty) {
      Provider.of<AuthProvider>(context, listen: false).login(name, email, password);
      Navigator.pushReplacementNamed(context, '/home');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 30.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // 1. The Icon
                const Icon(Icons.bolt, size: 70, color: Colors.purpleAccent),
                
                // 2. The Title (Only ONE "STRIVE" here)
                const Text(
                  "STRIVEDAILY",
                  style: TextStyle(
                    fontSize: 32, 
                    fontWeight: FontWeight.bold, 
                    letterSpacing: 8,
                    color: Colors.white,
                  ),
                ),
                
                // 3. The Tagline
                const SizedBox(height: 8), 
                const Text(
                  "YOUR DAILY HABIT TRACKER",
                  style: TextStyle(
                    fontSize: 12, 
                    letterSpacing: 2, 
                    color: Colors.purpleAccent,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                
                const SizedBox(height: 40), 

                // 4. Input Fields
                _buildField(_nameController, "NAME", Icons.person, false),
                const SizedBox(height: 12),
                _buildField(_emailController, "EMAIL", Icons.email, false),
                const SizedBox(height: 12),
                _buildField(_passwordController, "PASSWORD", Icons.lock, true),
                
                const SizedBox(height: 25),

                // 5. Login Button
                ElevatedButton(
                  onPressed: _login,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.purpleAccent,
                    minimumSize: const Size(double.infinity, 55), // Made slightly taller for better mobile feel
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: const Text(
                    "LOGIN", 
                    style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white, letterSpacing: 2)
                  ),
                ),

                // 6. Signup Redirect
                TextButton(
                  onPressed: () => Navigator.pushNamed(context, '/signup'),
                  child: const Text(
                    "CREATE NEW IDENTITY", 
                    style: TextStyle(color: Colors.white54, fontSize: 12)
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildField(TextEditingController controller, String hint, IconData icon, bool isPass) {
    return TextField(
      controller: controller,
      obscureText: isPass,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        prefixIcon: Icon(icon, color: Colors.purpleAccent, size: 18),
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.white30),
        contentPadding: const EdgeInsets.symmetric(vertical: 18),
        filled: true,
        fillColor: Colors.white10,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12), 
          borderSide: BorderSide.none
        ),
      ),
    );
  }
}