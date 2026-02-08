import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:table_calendar/table_calendar.dart';
import '../../providers/habit_provider.dart';
import '../../providers/auth_provider.dart';
import '../../models/habit_model.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("DASHBOARD", style: TextStyle(fontSize: 18, letterSpacing: 2)),
        actions: [
          IconButton(
            icon: const Icon(Icons.account_circle, color: Colors.cyanAccent),
            onPressed: () => Navigator.pushNamed(context, '/profile'),
          ),
          IconButton(
            icon: const Icon(Icons.logout, size: 20),
            onPressed: () {
              Provider.of<AuthProvider>(context, listen: false).logout();
              Navigator.pushReplacementNamed(context, '/');
            },
          ),
        ],
      ),
      body: Consumer<HabitProvider>(
        builder: (context, habitProvider, child) {
          if (habitProvider.isLoading) return const Center(child: CircularProgressIndicator());

          return SafeArea(
            child: ListView( // ListView is naturally scrollable for mobile
              padding: const EdgeInsets.all(16),
              children: [
                _buildStatsHeader(habitProvider),
                const SizedBox(height: 15),
                _buildStreakCalendar(habitProvider),
                const SizedBox(height: 15),
                const Text("ACTIVE MISSIONS", style: TextStyle(color: Colors.white38, fontSize: 12, fontWeight: FontWeight.bold)),
                const SizedBox(height: 10),
                if (habitProvider.habits.isEmpty)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 40),
                    child: Center(child: Text("NO HABITS INITIALIZED", style: TextStyle(color: Colors.white24))),
                  ),
                ...habitProvider.habits.map((h) => _buildHabitTile(context, h, habitProvider)),
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.purpleAccent,
        onPressed: () => Navigator.pushNamed(context, '/add-habit'),
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  Widget _buildStreakCalendar(HabitProvider provider) {
    final Set<String> allCompletions = {};
    for (var habit in provider.habits) {
      allCompletions.addAll(habit.completedDates);
    }

    return Container(
      padding: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(color: Colors.grey[900], borderRadius: BorderRadius.circular(15)),
      child: TableCalendar(
        focusedDay: DateTime.now(),
        firstDay: DateTime.now().subtract(const Duration(days: 30)),
        lastDay: DateTime.now(),
        calendarFormat: CalendarFormat.week,
        availableGestures: AvailableGestures.horizontalSwipe, // Prevents scrolling conflicts
        headerStyle: const HeaderStyle(formatButtonVisible: false, titleCentered: true),
        calendarStyle: const CalendarStyle(
          todayDecoration: BoxDecoration(color: Colors.white10, shape: BoxShape.circle),
        ),
        calendarBuilders: CalendarBuilders(
          defaultBuilder: (context, day, focusedDay) {
            String dayKey = day.toIso8601String().split('T')[0];
            if (allCompletions.contains(dayKey)) {
              return Center(
                child: Container(
                  width: 28, height: 28,
                  decoration: const BoxDecoration(color: Colors.purpleAccent, shape: BoxShape.circle),
                  child: Center(child: Text('${day.day}', style: const TextStyle(color: Colors.white, fontSize: 12))),
                ),
              );
            }
            return null;
          },
        ),
      ),
    );
  }

  Widget _buildStatsHeader(HabitProvider provider) {
    final stats = provider.stats;
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: Colors.grey[900], borderRadius: BorderRadius.circular(15)),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("LEVEL ${stats.level}", style: const TextStyle(fontWeight: FontWeight.bold)),
              Text("${stats.xp}/1000 XP", style: const TextStyle(color: Colors.purpleAccent, fontSize: 12)),
            ],
          ),
          const SizedBox(height: 10),
          LinearProgressIndicator(value: stats.xp / 1000, color: Colors.purpleAccent, backgroundColor: Colors.white10),
        ],
      ),
    );
  }

  Widget _buildHabitTile(BuildContext context, Habit habit, HabitProvider provider) {
    bool isDone = habit.isCompletedToday;
    return Card(
      color: Colors.grey[850],
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: Icon(IconData(habit.iconCode, fontFamily: 'MaterialIcons'), color: isDone ? Colors.purpleAccent : Colors.white54),
        title: Text(habit.title, style: TextStyle(fontSize: 14, decoration: isDone ? TextDecoration.lineThrough : null)),
        trailing: Checkbox(
          value: isDone,
          activeColor: Colors.purpleAccent,
          onChanged: (_) => provider.toggleHabit(habit.id),
        ),
      ),
    );
  }
}