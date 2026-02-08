import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/habit_provider.dart';

class SummaryScreen extends StatelessWidget {
  const SummaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("MISSION SUMMARY"),
      ),
      body: Consumer<HabitProvider>(
        builder: (context, provider, child) {
          // Calculate total completions across all habits
          int totalCompletions = 0;
          for (var habit in provider.habits) {
            totalCompletions += habit.completedDates.length;
          }

          return ListView(
            padding: const EdgeInsets.all(20),
            children: [
              _buildStatCard(
                "TOTAL MISSIONS",
                provider.habits.length.toString(),
                Icons.assignment_turned_in,
                Colors.blueAccent,
              ),
              const SizedBox(height: 20),
              _buildStatCard(
                "TOTAL COMPLETIONS",
                totalCompletions.toString(),
                Icons.check_circle,
                Colors.greenAccent,
              ),
              const SizedBox(height: 20),
              _buildStatCard(
                "CURRENT OPERATIVE LEVEL",
                provider.stats.level.toString(),
                Icons.trending_up,
                Colors.purpleAccent,
              ),
              const SizedBox(height: 40),
              const Text(
                "Keep pushing, Operative. Consistency is the key to system mastery.",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white54, fontStyle: FontStyle.italic),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        color: Colors.grey[900],
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: color.withOpacity(0.1),
            child: Icon(icon, color: color),
          ),
          const SizedBox(width: 20),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(color: Colors.white70, fontSize: 12, letterSpacing: 1),
              ),
              Text(
                value,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}