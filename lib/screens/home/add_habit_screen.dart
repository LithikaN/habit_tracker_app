import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/habit_model.dart';
import '../../providers/habit_provider.dart';

class AddHabitScreen extends StatefulWidget {
  const AddHabitScreen({super.key});

  @override
  State<AddHabitScreen> createState() => _AddHabitScreenState();
}

class _AddHabitScreenState extends State<AddHabitScreen> {
  final TextEditingController _titleController = TextEditingController();
  int _selectedIconCode = Icons.fitness_center.codePoint;
  String _selectedCategory = 'Health';

  final List<String> _categories = ['Health', 'Work', 'Mindset', 'Social', 'General'];
  
  final List<IconData> _availableIcons = [
    Icons.fitness_center, Icons.book, Icons.code, Icons.water_drop,
    Icons.self_improvement, Icons.nightlight_round, Icons.fastfood, Icons.payments,
  ];

  void _saveHabit() {
    final title = _titleController.text.trim();
    if (title.isEmpty) return;

    final newHabit = Habit(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      completedDates: [],
      iconCode: _selectedIconCode,
      colorValue: Colors.purpleAccent.value,
      category: _selectedCategory, // SAVING CATEGORY
    );

    Provider.of<HabitProvider>(context, listen: false).addHabit(newHabit);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("NEW MISSION")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("MISSION TITLE", style: TextStyle(color: Colors.white70, fontWeight: FontWeight.bold)),
            TextField(controller: _titleController, decoration: const InputDecoration(hintText: "e.g. Morning Run")),
            const SizedBox(height: 30),
            const Text("CATEGORY", style: TextStyle(color: Colors.white70, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              children: _categories.map((cat) {
                bool isSel = _selectedCategory == cat;
                return ChoiceChip(
                  label: Text(cat),
                  selected: isSel,
                  onSelected: (selected) => setState(() => _selectedCategory = cat),
                  selectedColor: Colors.purpleAccent,
                  labelStyle: TextStyle(color: isSel ? Colors.white : Colors.white60),
                );
              }).toList(),
            ),
            const SizedBox(height: 30),
            const Text("SELECT ICON", style: TextStyle(color: Colors.white70, fontWeight: FontWeight.bold)),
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
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: _saveHabit,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purpleAccent, 
                minimumSize: const Size(double.infinity, 50)
              ),
              child: const Text("ADD MISSION", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }
}