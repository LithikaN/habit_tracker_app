import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/habit_model.dart';
import '../providers/habit_provider.dart';

class HabitTile extends StatelessWidget {
  final Habit habit;

  const HabitTile({super.key, required this.habit});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<HabitProvider>(context, listen: false);
    bool isDone = habit.isCompletedToday;

    return Card(
      color: isDone ? Colors.purpleAccent.withOpacity(0.1) : Colors.grey[850],
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: ListTile(
        leading: Icon(
          IconData(habit.iconCode, fontFamily: 'MaterialIcons'),
          color: isDone ? Colors.purpleAccent : Colors.white54,
        ),
        title: Text(
          habit.title,
          style: TextStyle(
            decoration: isDone ? TextDecoration.lineThrough : null,
            color: isDone ? Colors.white54 : Colors.white,
            fontWeight: FontWeight.w500,
          ),
        ),
        trailing: Checkbox(
          value: isDone,
          activeColor: Colors.purpleAccent,
          onChanged: (_) {
            provider.toggleHabit(habit.id);
          },
        ),
        onLongPress: () {
          Navigator.pushNamed(
            context, 
            '/edit-habit', 
            arguments: habit
          );
        },
      ),
    );
  }
}