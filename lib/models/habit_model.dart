import 'package:hive/hive.dart';

part 'habit_model.g.dart';

@HiveType(typeId: 0)
class Habit extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  String title;

  @HiveField(2)
  List<String> completedDates;

  @HiveField(3)
  int iconCode;

  @HiveField(4)
  int colorValue;

  @HiveField(5) // NEW FIELD
  String category;

  Habit({
    required this.id,
    required this.title,
    required this.completedDates,
    required this.iconCode,
    required this.colorValue,
    this.category = 'General', // Default value for safety
  });

  bool get isCompletedToday {
    final today = DateTime.now().toIso8601String().split('T')[0];
    return completedDates.contains(today);
  }

  int get currentStreak {
    if (completedDates.isEmpty) return 0;
    int streak = 0;
    DateTime today = DateTime.now();
    DateTime checkDate = DateTime(today.year, today.month, today.day);
    String todayStr = checkDate.toIso8601String().split('T')[0];
    if (!completedDates.contains(todayStr)) {
      checkDate = checkDate.subtract(const Duration(days: 1));
    }
    for (int i = 0; i < 365; i++) {
      String dateStr = checkDate.toIso8601String().split('T')[0];
      if (completedDates.contains(dateStr)) {
        streak++;
        checkDate = checkDate.subtract(const Duration(days: 1));
      } else {
        break;
      }
    }
    return streak;
  }

  Habit copyWith({
    String? title,
    List<String>? completedDates,
    int? iconCode,
    int? colorValue,
    String? category,
  }) {
    return Habit(
      id: id,
      title: title ?? this.title,
      completedDates: completedDates ?? List.from(this.completedDates),
      iconCode: iconCode ?? this.iconCode,
      colorValue: colorValue ?? this.colorValue,
      category: category ?? this.category,
    );
  }
}