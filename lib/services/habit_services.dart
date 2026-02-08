import 'package:hive_flutter/hive_flutter.dart';
import '../models/habit_model.dart';

class HabitService {
  static const String habitBoxName = 'habits';

  // Open the box for habits
  Future<Box<Habit>> get _habitBox async => await Hive.openBox<Habit>(habitBoxName);

  // Add or Update a habit
  Future<void> saveHabit(Habit habit) async {
    final box = await _habitBox;
    await box.put(habit.id, habit);
  }

  // Get all stored habits
  Future<List<Habit>> getAllHabits() async {
    final box = await _habitBox;
    return box.values.toList();
  }

  // Delete a habit
  Future<void> deleteHabit(String id) async {
    final box = await _habitBox;
    await box.delete(id);
  }
}