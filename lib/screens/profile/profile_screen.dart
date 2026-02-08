import 'package:flutter/material.dart';
import '../../services/auth_services.dart';
import 'package:provider/provider.dart';
import '../../providers/habit_provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authService = AuthService();
    final habitProvider = Provider.of<HabitProvider>(context);
    
    // Calculate total completions across all habits
    int totalPoints = habitProvider.habits.fold(0, (sum, h) => sum + h.completedDates.length);
    int level = (totalPoints / 10).floor() + 1;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(elevation: 0, backgroundColor: Colors.white, foregroundColor: Colors.black),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),
            // CUSTOM AVATAR
            Center(
              child: Stack(
                alignment: Alignment.bottomRight,
                children: [
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(color: Colors.deepPurple, shape: BoxShape.circle),
                    child: const CircleAvatar(
                      radius: 60,
                      backgroundColor: Colors.white,
                      child: Icon(Icons.person, size: 70, color: Colors.deepPurple),
                    ),
                  ),
                  const CircleAvatar(
                    radius: 18,
                    backgroundColor: Colors.green,
                    child: Icon(Icons.check, size: 18, color: Colors.white),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 15),
            const Text("Habit Master", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            Text("Level $level Achiever", style: const TextStyle(color: Colors.grey)),
            
            const SizedBox(height: 30),
            
            // STATS SECTION
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildStatItem("Habits", habitProvider.habits.length.toString()),
                _buildStatItem("Total Done", totalPoints.toString()),
                _buildStatItem("Current Level", level.toString()),
              ],
            ),
            
            const SizedBox(height: 40),
            
            // LOGOUT
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: ListTile(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                tileColor: Colors.red.shade50,
                leading: const Icon(Icons.logout, color: Colors.red),
                title: const Text("Log Out", style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
                onTap: () => _showLogoutDialog(context, authService),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(String label, String value) {
    return Column(
      children: [
        Text(value, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.deepPurple)),
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 14)),
      ],
    );
  }

  void _showLogoutDialog(BuildContext context, AuthService auth) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Logout"),
        content: const Text("Are you sure?"),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("No")),
          TextButton(
            onPressed: () async {
              await auth.logout();
              if (!context.mounted) return;
              Navigator.pushNamedAndRemoveUntil(context, '/', (route) => false);
            },
            child: const Text("Yes, Logout", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}