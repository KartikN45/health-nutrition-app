import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../core/app_colors.dart';
import '../core/app_style.dart';

class UpgradeProScreen extends StatefulWidget {
  const UpgradeProScreen({super.key});

  @override
  State<UpgradeProScreen> createState() => _UpgradeProScreenState();
}

class _UpgradeProScreenState extends State<UpgradeProScreen> {

  String selectedPlan = 'yearly'; // default selected

  // ---------------- FEATURE CARD ----------------
  Widget featureCard(
      IconData icon,
      String title,
      String subtitle,
      ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            height: 42,
            width: 42,
            decoration: BoxDecoration(
              color: AppColors.primaryLight,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: AppColors.primary, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ---------------- PLAN CARD (PIXEL LOCKED) ----------------
  Widget planCard({

    required String planKey, // 'monthly' or 'yearly'
    required String title,
    required String price,
    required String period,
    String? saveText,
  }) {
    final bool selected = selectedPlan == planKey;
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () {
          setState(() {
            selectedPlan = planKey;
          });
        },
        child: SizedBox(
          width: 170,
          height: 136,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                width: double.infinity,
                height: double.infinity,
                padding: const EdgeInsets.fromLTRB(18, 16, 18, 14),
                decoration: BoxDecoration(
                  color: selected
                      ? (isDark
                      ? AppColors.primaryLight
                      : const Color(0xFFFFF1E8)) // stronger light peach
                      : Theme.of(context).cardColor,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: selected
                        ? AppColors.primary
                        : (isDark
                        ? Theme.of(context).dividerColor
                        : const Color(0xFFD1D5DB)), // light gray
                    width: 1.5,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.06),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: selected
                            ? (isDark ? Colors.black : Colors.black)
                            : (isDark ? Colors.white : Colors.black87),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      price,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: selected
                            ? Colors.black
                            : (isDark ? Colors.white : Colors.black),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      period,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: selected
                            ? const Color(0xFF6B7280)
                            : (isDark ? Colors.white70 : Colors.black54),
                      ),
                    ),
                    if (saveText != null) ...[
                      const SizedBox(height: 6),
                      Text(
                        saveText,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Color(0xFF22C55E),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ],
                ),
              ),

              // BEST VALUE badge
              if (selected)
                Positioned(
                  top: -10,
                  right: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color(0xFF22C55E),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: const Text(
                      "BEST VALUE",
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),

              // Tick
              if (selected)
                const Positioned(
                  top: 14,
                  right: 14,
                  child: Icon(
                    Icons.check,
                    size: 18,
                    color: AppColors.primary,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  // ---------------- UI ----------------
  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    // Crown
                    Container(
                      height: 56,
                      width: 56,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          colors: [
                            Color(0xFF9B59B6),
                            AppColors.primary,
                          ],
                        ),
                      ),
                      child: const Icon(
                        LucideIcons.crown,
                        color: Colors.white,
                        size: 26,
                      ),
                    ),

                    const SizedBox(height: 16),
                    const Text(
                      "Upgrade to Pro",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      "Unlock your full potential with premium features",
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),

                    const SizedBox(height: 24),

                    // Premium Features
                    Row(
                      children: const [
                        Icon(
                          LucideIcons.sparkles,
                          size: 16,
                          color: AppColors.primary,
                        ),
                        SizedBox(width: 6),
                        Text(
                          "Premium Features",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 14),

                    featureCard(
                      LucideIcons.user,
                      "Personal Dietitian",
                      "Get customized meal plans and nutrition advice",
                    ),
                    featureCard(
                      LucideIcons.dumbbell,
                      "Fitness Coach",
                      "Personalized workout routines for your goals",
                    ),
                    featureCard(
                      LucideIcons.messageCircle,
                      "24/7 Chat Support",
                      "Direct access to your coaches anytime",
                    ),
                    featureCard(
                      LucideIcons.bookOpen,
                      "Premium Recipes",
                      "Exclusive healthy recipes library",
                    ),

                    const SizedBox(height: 22),

                    const Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Choose Your Plan",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),

                    const SizedBox(height: 12),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        planCard(
                          planKey: 'monthly',
                          title: "Monthly",
                          price: "₹499",
                          period: "/month",
                        ),
                        const SizedBox(width: 16),
                        planCard(
                          planKey: 'yearly',
                          title: "Yearly",
                          price: "₹3,999",
                          period: "/year",
                          saveText: "Save ₹1,899",
                        ),
                      ],
                    ),

                    const SizedBox(height: 32),

                    // CTA
                    MouseRegion(
                      cursor: SystemMouseCursors.click,
                      child: GestureDetector(
                        onTap: () {
                          // 👉 handle start free trial
                          // Example:
                          debugPrint("Selected plan: $selectedPlan");
                        },
                        child: Container(
                          height: 54,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(999),
                            gradient: const LinearGradient(
                              colors: [
                                Color(0xFFFF7A2F),
                                Color(0xFFFF9A5C),
                              ],
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.12),
                                blurRadius: 20,
                                offset: const Offset(0, 10),
                              ),
                            ],
                          ),
                          child: Center(
                            child: Text(
                              "Start Free Trial",
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 14),

                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Text("7 Day\nFree Trial",
                            textAlign: TextAlign.center,
                            style: TextStyle(fontSize: 12)),
                        Text("No\nCommitment",
                            textAlign: TextAlign.center,
                            style: TextStyle(fontSize: 12)),
                        Text("Full\nAccess",
                            textAlign: TextAlign.center,
                            style: TextStyle(fontSize: 12)),
                      ],
                    ),

                    const SizedBox(height: 22),

                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: isDark
                            ? Theme.of(context).cardColor
                            : const Color(0xFFF8FAFC),

                        borderRadius: BorderRadius.circular(18),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.06),
                            blurRadius: 20,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          Text("⭐⭐⭐⭐⭐  4.9/5"),
                          SizedBox(height: 6),
                          Text(
                            "\"This app changed my life! Lost 10kg in 3 months with the coach's guidance.\"",
                            textAlign: TextAlign.center,
                            style: TextStyle(fontSize: 13),
                          ),
                          SizedBox(height: 4),
                          Text(
                            "— Priya S.",
                            style: Theme.of(context).textTheme.bodySmall,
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
      ),
    );
  }
}
