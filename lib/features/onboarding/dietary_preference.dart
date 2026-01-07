import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'health_condition.dart';


class DietaryPreferenceScreen extends StatefulWidget {
  const DietaryPreferenceScreen({super.key});

  @override
  State<DietaryPreferenceScreen> createState() =>
      _DietaryPreferenceScreenState();
}

class _DietaryPreferenceScreenState extends State<DietaryPreferenceScreen> {
  String _selected = 'Pure Vegetarian';

  final List<_DietOption> _options = const [
    _DietOption(
      title: 'Vegan',
      icon: LucideIcons.leaf,
    ),
    _DietOption(
      title: 'Pure Vegetarian',
      icon: LucideIcons.salad,
    ),
    _DietOption(
      title: 'Non-Vegetarian',
      icon: LucideIcons.drumstick,
    ),
    _DietOption(
      title: 'Eggetarian',
      icon: LucideIcons.egg,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FBF8),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 16),

                    // Back button
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_back),
                    ),

                    const SizedBox(height: 8),

                    // Logo
                    Center(
                      child: CircleAvatar(
                        radius: 22,
                        backgroundColor: Colors.orange
                        ,
                        child: Icon(
                          LucideIcons.leaf,
                          color: Colors.white,
                          size: 22,
                        ),
                      ),
                    ),

                    const SizedBox(height: 12),

                    // Progress dots
                    Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _stepDot(),
                          _stepDot(active: true),
                          _stepDot(),
                        ],
                      ),
                    ),

                    const SizedBox(height: 32),

                    const Text(
                      "What's your dietary preference?",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 6),
                    const Text(
                      'This helps us personalize your meal plans',
                      style: TextStyle(color: Colors.grey),
                    ),

                    const SizedBox(height: 24),

                    // Options
                    for (final option in _options) ...[
                      _dietTile(option),
                      const SizedBox(height: 12),
                    ],

                    const SizedBox(height: 32),

                    // Next button
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.orange
                          ,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const HealthConditionScreen(),
                            ),
                          );
                        },

                        child: const Text(
                          'Next',
                          style: TextStyle(
                            fontSize: 15,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ---------------- UI WIDGETS ----------------

  Widget _dietTile(_DietOption option) {
    final bool isSelected = _selected == option.title;

    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: () {
        setState(() {
          _selected = option.title;
        });
      },
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFE6F7EC) : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? Colors.orange
                : Colors.grey.shade300,
            width: 1.2,
          ),
        ),
        child: Row(
          children: [
            // Icon bubble
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                shape: BoxShape.circle,
              ),
              child: Icon(
                option.icon,
                size: 20,
                color: Colors.orange
                ,
              ),
            ),

            const SizedBox(width: 12),

            Expanded(
              child: Text(
                option.title,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),

            // Check / Radio
            isSelected
                ? const Icon(
              Icons.check_circle,
              color: Colors.orange
              ,
            )
                : Icon(
              Icons.radio_button_unchecked,
              color: Colors.grey.shade400,
            ),
          ],
        ),
      ),
    );
  }

  Widget _stepDot({bool active = false}) {
    return Container(
      width: active ? 28 : 10,
      height: 6,
      margin: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
        color: active ? Colors.orange
            : Colors.grey.shade300,
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}

// ---------------- MODEL ----------------

class _DietOption {
  final String title;
  final IconData icon;

  const _DietOption({
    required this.title,
    required this.icon,
  });
}
