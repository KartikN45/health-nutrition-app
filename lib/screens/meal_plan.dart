import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../core/app_colors.dart';
import '../core/app_style.dart';

class MealPlanScreen extends StatelessWidget {
  const MealPlanScreen({super.key});

  // ---------- SUMMARY CARD ----------
  Widget summaryCard({
    required BuildContext context,
    required String title,
    required String value,
    required String total,
    required Color color,
    required IconData icon,
    required double progress,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: AppStyles.card(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                height: 36,
                width: 36,
                decoration: BoxDecoration(
                  color: color.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: color, size: 18),
              ),
              const SizedBox(width: 8),
              Text(title, style: AppStyles.sub(context)),
            ],
          ),
          const SizedBox(height: 10),
          LinearProgressIndicator(
            value: progress,
            color: color,
            backgroundColor: color.withOpacity(0.15),
            minHeight: 6,
            borderRadius: BorderRadius.circular(8),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Text(value, style: AppStyles.title(context)),
              const SizedBox(width: 4),
              Text("/ $total", style: AppStyles.sub(context)),
            ],
          ),
        ],
      ),
    );
  }

  // ---------- MEAL TILE ----------
  Widget mealTile({
    required BuildContext context,
    required String title,
    required String desc,
    required String kcal,
    required Color color,
    required IconData icon,
    VoidCallback? onTap,
  }) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          margin: const EdgeInsets.only(bottom: 14),
          padding: const EdgeInsets.all(16),
          decoration: AppStyles.card(context),
          child: Row(
            children: [
              Container(
                height: 44,
                width: 44,
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: Colors.white),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: AppStyles.title(context)),
                    const SizedBox(height: 4),
                    Text(desc, style: AppStyles.sub(context)),
                  ],
                ),
              ),
              if (kcal.isNotEmpty)
                Text(
                  kcal,
                  style: const TextStyle(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              const SizedBox(width: 10),
              const Icon(Icons.add, color: Colors.grey),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SingleChildScrollView(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  // ---------- HEADER ----------
                  Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Meal Plan",
                            style: AppStyles.heading(context),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            "Today's nutrition",
                            style: AppStyles.sub(context),
                          ),
                        ],
                      ),
                      const Spacer(),
                      Container(
                        height: 44,
                        width: 44,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.primary,
                        ),
                        child: const Icon(Icons.add, color: Colors.white),
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  // ---------- SUMMARY ----------
                  Row(
                    children: [
                      Expanded(
                        child: summaryCard(
                          context: context,
                          title: "Calories",
                          value: "1,450",
                          total: "2,000 kcal",
                          color: AppColors.primary,
                          icon: LucideIcons.flame,
                          progress: 0.72,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: summaryCard(
                          context: context,
                          title: "Water",
                          value: "6",
                          total: "8 glasses",
                          color: Colors.blue,
                          icon: LucideIcons.droplet,
                          progress: 0.75,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  // ---------- MEALS ----------
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Today's Meals",
                      style: AppStyles.title(context),
                    ),
                  ),

                  const SizedBox(height: 14),

                  mealTile(
                    context: context,
                    title: "Breakfast",
                    desc: "Oatmeal with berries, Green tea",
                    kcal: "420 kcal",
                    color: Colors.orange,
                    icon: LucideIcons.coffee,
                  ),
                  mealTile(
                    context: context,
                    title: "Lunch",
                    desc: "Grilled chicken salad, Brown rice",
                    kcal: "650 kcal",
                    color: Colors.green,
                    icon: LucideIcons.sun,
                  ),
                  mealTile(
                    context: context,
                    title: "Snacks",
                    desc: "Almonds, Apple",
                    kcal: "180 kcal",
                    color: Colors.deepOrange,
                    icon: LucideIcons.apple,
                  ),
                  mealTile(
                    context: context,
                    title: "Beverages",
                    desc: "Green smoothie",
                    kcal: "50 kcal",
                    color: Colors.blue,
                    icon: LucideIcons.glassWater,
                  ),
                  mealTile(
                    context: context,
                    title: "Dinner",
                    desc: "Tap to add meals",
                    kcal: "",
                    color: Colors.purple,
                    icon: LucideIcons.moon,
                  ),

                  const SizedBox(height: 20),

                  // ---------- ADD MEAL ----------
                  MouseRegion(
                    cursor: SystemMouseCursors.click,
                    child: Container(
                      height: 56,
                      width: double.infinity,
                      decoration: AppStyles.gradientBtn,
                      child: const Center(
                        child: Text(
                          "+ Add Meal",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
