import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/habit_model.dart';
import '../../providers/habit_provider.dart';

class EditHabitScreen extends StatefulWidget {
  final Habit habit;

  const EditHabitScreen({super.key, required this.habit});

  @override
  State<EditHabitScreen> createState() => _EditHabitScreenState();
}

class _EditHabitScreenState extends State<EditHabitScreen> {
  late TextEditingController _titleController;
  late int _selectedIconCode;

  final List<IconData> _availableIcons = [
    Icons.fitness_center,
    Icons.book,
    Icons.code,
    Icons.water_drop,
    Icons.self_improvement,
    Icons.nightlight_round,
    Icons.fastfood,
    Icons.payments,
  ];

  @override
  void initState() {
    super.initState();
    // Initialize with existing habit data
    _titleController = TextEditingController(text: widget.habit.title);
    _selectedIconCode = widget.habit.iconCode;
  }

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  void _updateHabit() {
    final newTitle = _titleController.text.trim();
    if (newTitle.isEmpty) return;

    // Update the local object
    widget.habit.title = newTitle;
    widget.habit.iconCode = _selectedIconCode;

    // Save to Hive via the habit's built-in save method (from HiveObject)
    widget.habit.save();
    
    // Trigger provider to refresh by calling initHabits
    Provider.of<HabitProvider>(context, listen: false).initHabits();
    
    Navigator.pop(context);
  }

  void _deleteHabit() {
    // HiveObject provides a delete() method that removes it from the box
    widget.habit.delete();
    
    // Notify provider that the list has changed
    Provider.of<HabitProvider>(context, listen: false).initHabits();
    
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("MODIFY MISSION"),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_forever, color: Colors.redAccent),
            onPressed: _deleteHabit,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("UPDATE OBJECTIVE TITLE", 
              style: TextStyle(color: Colors.white70, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(border: OutlineInputBorder()),
            ),
            const SizedBox(height: 30),
            const Text("UPDATE ICON", 
              style: TextStyle(color: Colors.white70, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Wrap(
              spacing: 15,
              runSpacing: 15,
              children: _availableIcons.map((icon) {
                bool isSelected = _selectedIconCode == icon.codePoint;
                return GestureDetector(
                  onTap: () => setState(() => _selectedIconCode = icon.codePoint),
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: isSelected ? Colors.purpleAccent : Colors.grey[900],
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(icon, color: isSelected ? Colors.white : Colors.white54),
                  ),
                );
              }).toList(),
            ),
            const Spacer(),
            ElevatedButton(
              onPressed: _updateHabit,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purpleAccent,
                minimumSize: const Size(double.infinity, 50),
              ),
              child: const Text("CONFIRM CHANGES"),
            ),
          ],
        ),
      ),
    );
  }
}