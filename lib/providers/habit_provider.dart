import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/habit_model.dart';

class HabitProvider with ChangeNotifier {
  List<Habit> _habits = [];
  bool _isLoading = true;
  final Box<Habit> _habitBox = Hive.box<Habit>('habitBox_final');

  List<Habit> get habits => _habits;
  bool get isLoading => _isLoading;

  HabitProvider() {
    initHabits();
  }

  // Fetches habits from Hive and updates the UI state
  void initHabits() {
    _isLoading = true;
    _habits = _habitBox.values.toList();
    _isLoading = false;
    notifyListeners();
  }

  // Adds a habit, saves it to Hive, and IMMEDIATELY refreshes the list
  void addHabit(Habit habit) async {
    await _habitBox.put(habit.id, habit);
    // Refresh the local list and notify all listening UI components
    _habits = _habitBox.values.toList();
    notifyListeners();
  }

  // Toggles completion and updates the database
  void toggleHabit(String id) async {
    final habitIndex = _habits.indexWhere((h) => h.id == id);
    if (habitIndex != -1) {
      final habit = _habits[habitIndex];
      final today = DateTime.now().toIso8601String().split('T')[0];

      if (habit.completedDates.contains(today)) {
        habit.completedDates.remove(today);
      } else {
        habit.completedDates.add(today);
      }

      await habit.save();
      notifyListeners();
    }
  }

  // Stats calculation for the header
  ({int level, int xp, int xpToNextLevel}) get stats {
    int totalCompletions = 0;
    for (var habit in _habits) {
      totalCompletions += habit.completedDates.length;
    }

    int xpPerCompletion = 50;
    int totalXp = totalCompletions * xpPerCompletion;
    int level = (totalXp / 1000).floor() + 1;
    int currentLevelXp = totalXp % 1000;

    return (level: level, xp: currentLevelXp, xpToNextLevel: 1000);
  }
}