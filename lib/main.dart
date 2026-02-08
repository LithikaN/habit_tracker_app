import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'models/habit_model.dart';
import 'providers/habit_provider.dart';
import 'providers/auth_provider.dart';

import 'screens/auth/login_screen.dart';
import 'screens/auth/signup_screen.dart';
import 'screens/auth/onboarding_screen.dart';
import 'screens/home/home_screen.dart';
import 'screens/home/add_habit_screen.dart';
import 'screens/home/edit_habit_screen.dart';
import 'screens/home/summary_screen.dart';
import 'screens/home/progress_screen.dart';
import 'screens/home/profile_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  await Hive.initFlutter();
  Hive.registerAdapter(HabitAdapter());
  
  // --- TEMPORARY FIX: WIPE OLD DATA ---
  // Run the app once with this line, then you can comment it out
  await Hive.deleteBoxFromDisk('habitBox_final'); 
  // ------------------------------------

  await Hive.openBox<Habit>('habitBox_final');

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => HabitProvider()),
      ],
      child: const StriveApp(),
    ),
  );
}

class StriveApp extends StatelessWidget {
  const StriveApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Strive Habit Tracker',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: Colors.black,
        primaryColor: Colors.purpleAccent,
        colorScheme: const ColorScheme.dark(
          primary: Colors.purpleAccent,
          secondary: Colors.cyanAccent,
        ),
      ),
      initialRoute: '/',
      onGenerateRoute: (settings) {
        switch (settings.name) {
          case '/':
            return MaterialPageRoute(builder: (_) => const LoginScreen());
          case '/signup':
            return MaterialPageRoute(builder: (_) => const SignupScreen());
          case '/onboarding':
            return MaterialPageRoute(builder: (_) => const OnboardingScreen());
          case '/home':
            return MaterialPageRoute(builder: (_) => const HomeScreen());
          case '/add-habit':
            return MaterialPageRoute(builder: (_) => const AddHabitScreen());
          case '/edit-habit':
            final habit = settings.arguments as Habit;
            return MaterialPageRoute(builder: (_) => EditHabitScreen(habit: habit));
          case '/summary':
            return MaterialPageRoute(builder: (_) => const SummaryScreen());
          case '/progress':
            return MaterialPageRoute(builder: (_) => const ProgressScreen());
          case '/profile':
            return MaterialPageRoute(builder: (_) => const ProfileScreen());
          default:
            return MaterialPageRoute(builder: (_) => const LoginScreen());
        }
      },
    );
  }
}