import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/habit_provider.dart';
import '../../providers/auth_provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthProvider>(context);
    final habitProvider = Provider.of<HabitProvider>(context);
    
    int totalCompletions = 0;
    int maxStreak = 0;
    
    for (var habit in habitProvider.habits) {
      totalCompletions += habit.completedDates.length;
      if (habit.currentStreak > maxStreak) maxStreak = habit.currentStreak;
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("PROFILE", style: TextStyle(letterSpacing: 2)),
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            // Profile Avatar Section
            const Center(
              child: Stack(
                alignment: Alignment.bottomRight,
                children: [
                  CircleAvatar(
                    radius: 60,
                    backgroundColor: Colors.purpleAccent,
                    child: Icon(Icons.person, size: 60, color: Colors.white),
                  ),
                  CircleAvatar(
                    radius: 18,
                    backgroundColor: Colors.cyanAccent,
                    child: Icon(Icons.verified, size: 20, color: Colors.black),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Text(
              auth.currentUser.toUpperCase(),
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, letterSpacing: 1.5),
            ),
            Text(
              "Rank: ${auth.getRank(maxStreak)}", // INTEGRATED DYNAMIC RANK
              style: TextStyle(color: Colors.cyanAccent.withOpacity(0.8), letterSpacing: 1),
            ),
            const SizedBox(height: 40),

            // Stats Grid
            _buildStatRow("TOTAL MISSIONS", habitProvider.habits.length.toString(), Icons.assignment),
            const SizedBox(height: 16),
            _buildStatRow("TOTAL COMPLETIONS", totalCompletions.toString(), Icons.done_all),
            const SizedBox(height: 16),
            _buildStatRow("BEST ACTIVE STREAK", "$maxStreak DAYS", Icons.local_fire_department),
            const SizedBox(height: 16),
            _buildStatRow("CURRENT LEVEL", habitProvider.stats.level.toString(), Icons.trending_up),

            const SizedBox(height: 40),
            
            // Motivation Quote Box
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.grey[900],
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: Colors.white10),
              ),
              child: const Column(
                children: [
                  Icon(Icons.format_quote, color: Colors.purpleAccent),
                  SizedBox(height: 10),
                  Text(
                    "\"Discipline is the bridge between goals and accomplishment.\"",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontStyle: FontStyle.italic, color: Colors.white70),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatRow(String label, String value, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.cyanAccent, size: 20),
          const SizedBox(width: 16),
          Text(label, style: const TextStyle(color: Colors.white54, fontSize: 12, fontWeight: FontWeight.bold)),
          const Spacer(),
          Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
        ],
      ),
    );
  }
}