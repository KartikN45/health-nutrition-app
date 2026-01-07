import 'package:flutter/material.dart';
import 'features/auth/signup.dart';
import 'features/auth/signin.dart';
import 'screens/upgrade_pro.dart';
import 'screens/meal_plan.dart';
import 'screens/progress.dart';
import 'screens/profile.dart';
import 'core/app_colors.dart';
import 'core/theme_controller.dart';
import 'package:meal_plan/features/onboarding/habit_selection_screen.dart';

void main() {
  runApp(const MyNutritionCoachApp());
}

class MyNutritionCoachApp extends StatelessWidget {
  const MyNutritionCoachApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Nutrition App',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrangeAccent),
      ),

      // 👇 App starts from Sign In
      initialRoute: '/signin',

      routes: {
        '/signin': (context) => const SignInScreen(),
        '/signup': (context) => const SignUpScreen(),

        // Optional future routes
        '/meal-plan': (context) => const MealPlanScreen(),
        '/progress': (context) => const ProgressScreen(),
        '/profile': (context) => const ProfileScreen(),
        '/upgrade-pro': (context) => const UpgradeProScreen(),
      },
    );
  }
}
