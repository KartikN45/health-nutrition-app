import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'referral_source_screen.dart';

class HabitSelectionScreen extends StatefulWidget {
  const HabitSelectionScreen({super.key});

  @override
  State<HabitSelectionScreen> createState() => _HabitSelectionScreenState();
}

class _HabitSelectionScreenState extends State<HabitSelectionScreen> {
  final Set<String> _selectedHabits = {};

  final List<_HabitOption> _habits = const [
    _HabitOption('Smoking', LucideIcons.cigarette),
    _HabitOption('Alcohol', LucideIcons.wine),
    _HabitOption('Late-night eating', LucideIcons.moon),
    _HabitOption('Sugary drinks', LucideIcons.coffee),
    _HabitOption('No bad habits', LucideIcons.checkCircle),
  ];

  bool get _noHabitSelected =>
      _selectedHabits.contains('No bad habits');

  // ---------------- SAVE & CONTINUE ----------------
  Future<void> _onNext() async {
    final prefs = await SharedPreferences.getInstance();

    final bool hasHabitTracker =
        _selectedHabits.isNotEmpty &&
            !_selectedHabits.contains('No bad habits');

    await prefs.setBool('hasHabitTracker', hasHabitTracker);

    if (hasHabitTracker) {
      await prefs.setStringList(
        'selectedHabits',
        _selectedHabits.toList(),
      );
    } else {
      await prefs.remove('selectedHabits');
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => const ReferralSourceScreen(),
      ),
    );
  }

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

                    // Back
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_back),
                    ),

                    const SizedBox(height: 8),

                    // Icon
                    Center(
                      child: CircleAvatar(
                        radius: 22,
                        backgroundColor: Colors.orange,
                        child: const Icon(
                          LucideIcons.repeat,
                          color: Colors.white,
                          size: 22,
                        ),
                      ),
                    ),

                    const SizedBox(height: 24),

                    const Text(
                      'Do you want to track any habits?',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 6),
                    const Text(
                      'This helps us personalize your daily goals',
                      style: TextStyle(color: Colors.grey),
                    ),

                    const SizedBox(height: 24),

                    // Habit options
                    for (final habit in _habits) ...[
                      _habitTile(habit),
                      const SizedBox(height: 12),
                    ],

                    const SizedBox(height: 32),

                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.orange,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        onPressed: _onNext,
                        child: const Text(
                          'Continue',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 15,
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

  // ---------------- HABIT TILE ----------------
  Widget _habitTile(_HabitOption habit) {
    final bool isSelected = _selectedHabits.contains(habit.title);
    final bool isNoHabit = habit.title == 'No bad habits';
    final bool isDisabled = _noHabitSelected && !isNoHabit;

    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: isDisabled
          ? null
          : () {
        setState(() {
          if (isSelected) {
            _selectedHabits.remove(habit.title);
          } else {
            if (isNoHabit) {
              _selectedHabits.clear();
            } else {
              _selectedHabits.remove('No bad habits');
            }
            _selectedHabits.add(habit.title);
          }
        });
      },
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFFFEFE6) : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? Colors.orange : Colors.grey.shade300,
            width: 1.2,
          ),
        ),
        child: Opacity(
          opacity: isDisabled ? 0.4 : 1,
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.orange.withOpacity(0.12),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  habit.icon,
                  size: 20,
                  color: Colors.orange,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  habit.title,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              isSelected
                  ? const Icon(Icons.check_circle, color: Colors.orange)
                  : Icon(
                Icons.radio_button_unchecked,
                color: Colors.grey.shade400,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------- MODEL ----------------
class _HabitOption {
  final String title;
  final IconData icon;

  const _HabitOption(this.title, this.icon);
}
