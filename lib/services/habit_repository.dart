import 'package:hive_flutter/hive_flutter.dart';
import 'dart:developer' as dev;
import '../models/habit_model.dart';

/// Repository-style wrapper to harden Hive access patterns.
/// This acts as a security layer for your data.
class HabitRepository {
  final String _boxName = 'habitBox_v3';

  Box<Habit> get _box => Hive.box<Habit>(_boxName);

  // Safe read with fallback
  List<Habit> getAllHabits() {
    try {
      return _box.values.toList();
    } catch (e) {
      dev.log("🚨 Repository Read Error: $e");
      return [];
    }
  }

  // Input validation before writing to disk
  Future<void> saveHabit(Habit habit) async {
    if (habit.title.trim().isEmpty) {
      dev.log("⚠️ Blocked invalid write: Empty title");
      return;
    }
    
    try {
      await _box.put(habit.id, habit);
      dev.log("✅ Data Integrity: Habit ${habit.id} persisted safely.");
    } catch (e) {
      dev.log("🚨 Repository Write Error: $e");
      rethrow; 
    }
  }

  Future<void> deleteHabit(String id) async {
    try {
      await _box.delete(id);
    } catch (e) {
      dev.log("🚨 Repository Delete Error: $e");
    }
  }
}