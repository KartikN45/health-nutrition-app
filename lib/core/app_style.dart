import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppStyles {
  static TextStyle heading(BuildContext context) => TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.bold,
    color: Theme.of(context).textTheme.titleLarge!.color,
  );

  static TextStyle title(BuildContext context) => TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w600,
    color: Theme.of(context).textTheme.bodyLarge!.color,
  );

  static TextStyle sub(BuildContext context) => TextStyle(
    fontSize: 13,
    color: Theme.of(context).textTheme.bodySmall!.color,
  );

  static BoxDecoration card(BuildContext context) => BoxDecoration(
    color: Theme.of(context).cardColor,
    borderRadius: BorderRadius.circular(20),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withOpacity(0.05),
        blurRadius: 12,
        offset: const Offset(0, 4),
      ),
    ],
  );

  static BoxDecoration gradientBtn = BoxDecoration(
    gradient: const LinearGradient(
      colors: [AppColors.primary, Color(0xFFFF9A5C)],
    ),
    borderRadius: BorderRadius.circular(30),
  );
}