import 'package:hive/hive.dart';

// This is required for Hive code generation
part 'user_stats.g.dart';

@HiveType(typeId: 2)
class UserStats extends HiveObject {
  @HiveField(0)
  int xp;

  @HiveField(1)
  int level;

  @HiveField(2)
  int streakFreezes;

  UserStats({
    this.xp = 0,
    this.level = 1,
    this.streakFreezes = 0,
  });

  // Helper to calculate XP required for the next level
  int get xpToNextLevel => level * 100;
}