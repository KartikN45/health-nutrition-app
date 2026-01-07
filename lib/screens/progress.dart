import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../core/app_colors.dart';
import '../core/app_style.dart';

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

  // ---------- SMALL STAT CARD ----------
  Widget statCard({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String value,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: AppStyles.card(context),
      child: Row(
        children: [
          Container(
            height: 34,
            width: 34,
            decoration: BoxDecoration(
              color: color.withOpacity(0.15),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, size: 18, color: color),
          ),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: AppStyles.sub(context)),
              const SizedBox(height: 4),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ---------- MACRO BAR ----------
  Widget macroBar({
    required BuildContext context,
    required String title,
    required String value,
    required double progress,
    required Color color,
  }) {
    return Column(
      children: [
        Row(
          children: [
            Text(title, style: AppStyles.sub(context)),
            const Spacer(),
            Text(value, style: AppStyles.sub(context)),
          ],
        ),
        const SizedBox(height: 6),
        LinearProgressIndicator(
          value: progress,
          color: color,
          backgroundColor: color.withOpacity(0.15),
          minHeight: 6,
          borderRadius: BorderRadius.circular(8),
        ),
      ],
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
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ---------- HEADER ----------
                  const Text(
                    "Progress",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "Track your journey",
                    style: AppStyles.sub(context),
                  ),

                  const SizedBox(height: 20),

                  // ---------- DAILY CALORIES ----------
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: AppStyles.card(context),
                    child: Row(
                      children: [
                        // Circle
                        Stack(
                          alignment: Alignment.center,
                          children: [
                            SizedBox(
                              height: 110,
                              width: 110,
                              child: CircularProgressIndicator(
                                value: 0.72,
                                strokeWidth: 10,
                                backgroundColor:
                                AppColors.primary.withOpacity(0.15),
                                color: AppColors.primary,
                              ),
                            ),
                            Column(
                              mainAxisSize: MainAxisSize.min,
                              children: const [
                                Text(
                                  "1450",
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                Text(
                                  "kcal",
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(width: 20),

                        // Info
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Goal", style: AppStyles.sub(context)),
                            SizedBox(height: 4),
                            Text(
                              "2000 kcal",
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            SizedBox(height: 12),
                            Text("Remaining", style: AppStyles.sub(context)),
                            SizedBox(height: 4),
                            Text(
                              "550 kcal",
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: Colors.green,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),

                  // ---------- MACRONUTRIENTS ----------
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: AppStyles.card(context),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Macronutrients",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 16),
                        macroBar(
                          context: context,
                          title: "Carbohydrates",
                          value: "165g / 250g",
                          progress: 0.66,
                          color: Colors.orange,
                        ),
                        const SizedBox(height: 14),
                        macroBar(
                          context: context,
                          title: "Protein",
                          value: "85g / 120g",
                          progress: 0.7,
                          color: AppColors.primary,
                        ),
                        const SizedBox(height: 14),
                        macroBar(
                          context: context,
                          title: "Fats",
                          value: "45g / 65g",
                          progress: 0.69,
                          color: Colors.blue,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),

                  // ---------- WEEKLY REVIEW ----------
                  const Text(
                    "Weekly Review",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 14),

                  Row(
                    children: [
                      Expanded(
                        child: statCard(
                          context: context,
                          icon: LucideIcons.trendingDown,
                          title: "Weight Loss",
                          value: "-1.2 kg",
                          color: Colors.green,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: statCard(
                          context: context,
                          icon: LucideIcons.activity,
                          title: "Workouts",
                          value: "5",
                          color: Colors.orange,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: statCard(
                          context: context,
                          icon: LucideIcons.flame,
                          title: "Avg Calories",
                          value: "1,680",
                          color: AppColors.primary,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: statCard(
                          context: context,
                          icon: LucideIcons.zap,
                          title: "Best Streak",
                          value: "12 days",
                          color: Colors.green,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  // ---------- SMART ADJUSTMENTS ----------
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Theme.of(context).brightness == Brightness.dark
                          ? const Color(0xFF064E3B) // dark teal
                          : const Color(0xFFE9F7F2),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(LucideIcons.target, size: 18),
                            SizedBox(width: 8),
                            Text(
                              "Smart Adjustments",
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),

                        ListTile(
                          contentPadding: EdgeInsets.zero,
                          title: const Text("Protein",
                              style: TextStyle(fontSize: 13)),
                          subtitle: const Text("Increase by 15g",
                              style: TextStyle(fontSize: 12)),
                          trailing: const Icon(Icons.chevron_right),
                        ),
                        ListTile(
                          contentPadding: EdgeInsets.zero,
                          title: const Text("Workout",
                              style: TextStyle(fontSize: 13)),
                          subtitle: const Text("Add 1 session",
                              style: TextStyle(fontSize: 12)),
                          trailing: const Icon(Icons.chevron_right),
                        ),

                        const SizedBox(height: 12),

                        MouseRegion(
                          cursor: SystemMouseCursors.click,
                          child: GestureDetector(
                            onTap: () {
                              // TODO: Apply adjustments action
                            },
                            child: Container(
                              height: 44,
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: Colors.teal,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Center(
                                child: Text(
                                  "Apply Adjustments",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  // ---------- HEALTH TIP ----------
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: AppStyles.card(context),
                    child: Row(
                      children: const [
                        Icon(LucideIcons.lightbulb,
                            color: Colors.orange),
                        SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            "Try to eat your largest meal earlier in the day. "
                                "Studies show this can improve metabolism and weight management.",
                            style: TextStyle(fontSize: 12),
                          ),
                        ),
                      ],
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