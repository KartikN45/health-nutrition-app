import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:meal_plan/features/onboarding/habit_selection_screen.dart';


class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

bool _showHabitTracker = false;
List<String> _selectedHabits = [];

class _DashboardPageState extends State<DashboardPage> {
  // ---------------- WATER ----------------
  int waterGlasses = 0;
  final int maxWaterGlasses = 8;
  final int maxGlasses = 8;     //
  final int mlPerGlass = 250;

  // ---------------- SLEEP ----------------
  TimeOfDay? _bedTime;
  TimeOfDay? _wakeTime;
  Duration? _sleepDuration;


  bool _showHabitTracker = false;
  List<String> _habits = [];


  // ---------------- TIME PICKER ----------------
  Future<void> _pickTime(bool isBedTime) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
      helpText: isBedTime ? 'Select Bedtime' : 'Select Wake Time',
    );

    if (picked == null) return;

    setState(() {
      if (isBedTime) {
        _bedTime = picked;
      } else {
        _wakeTime = picked;
      }

      if (_bedTime != null && _wakeTime != null) {
        final now = DateTime.now();

        DateTime bed = DateTime(
          now.year,
          now.month,
          now.day,
          _bedTime!.hour,
          _bedTime!.minute,
        );

        DateTime wake = DateTime(
          now.year,
          now.month,
          now.day,
          _wakeTime!.hour,
          _wakeTime!.minute,
        );

        if (wake.isBefore(bed)) {
          wake = wake.add(const Duration(days: 1));
        }

        _sleepDuration = wake.difference(bed);
      }
    });
  }
  @override
  void initState() {
    super.initState();
    _loadHabitTracker();
  }

  Future<void> _loadHabitTracker() async {
    final prefs = await SharedPreferences.getInstance();

    setState(() {
      _showHabitTracker = prefs.getBool('hasHabitTracker') ?? false;
      _selectedHabits = prefs.getStringList('selectedHabits') ?? [];
    });
  }


  // ---------------- UI ----------------
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _header(),
            const SizedBox(height: 16),

            _mealPlanCard(),
            _workoutCard(),
            _coachTipCard(),
            _waterTrackerCard(),
            _sleepTrackerCard(),
            if (_showHabitTracker) _habitTrackerCard(),
            _dailyUsageCard(),
          ],
        ),
      ),
    );
  }



  Widget _dashboardCard({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: child,
    );
  }

  // ---------------- HEADER ----------------
  Widget _header() {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Good Morning!',
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
        ),
        SizedBox(height: 4),
        Text(
          'Tuesday, Jan 6',
          style: TextStyle(color: Colors.grey),
        ),
      ],
    );
  }


  Widget _mealPlanCard() {
    return _dashboardCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Today\'s Meal Plan',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 12),
          _mealRow('Breakfast'),
          _mealRow('Lunch'),
          _mealRow('Dinner'),
        ],
      ),
    );
  }

  Widget _mealRow(String title) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade200),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title),
          const Icon(Icons.chevron_right, color: Colors.grey),
        ],
      ),
    );
  }

  // ---------------- WORKOUT ----------------
  Widget _workoutCard() {
    return _dashboardCard(
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Today\'s Workout',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          SizedBox(height: 6),
          Text(
            'Time duration • calories • exercises',
            style: TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }

  // ---------------- COACH TIP ----------------
  Widget _coachTipCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFFFF4E5), Color(0xFFFFFBF3)],
        ),
        borderRadius: BorderRadius.circular(18),
      ),
      child: const Row(
        children: [
          CircleAvatar(
            backgroundColor: Color(0xFFFFE1B0),
            child: Icon(Icons.lightbulb, color: Colors.orange),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Text(
              'Stretch for 10 minutes daily to improve flexibility and reduce stress 🧘',
            ),
          ),
        ],
      ),
    );
  }

  // ---------------- WATER TRACKER ----------------
  Widget _waterTrackerCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF5EC),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          // LEFT SIDE (+ button + text)
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Water Intake',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),

              Row(
                children: [
                  GestureDetector(
                    onTap: waterGlasses < maxGlasses
                        ? () {
                      setState(() => waterGlasses++);
                    }
                        : null,
                    child: Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: Colors.orange,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.orange.withOpacity(0.4),
                            blurRadius: 10,
                          ),
                        ],
                      ),
                      child: const Icon(Icons.add, color: Colors.white),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    '${waterGlasses * mlPerGlass} ml / 2.0 L',
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ],
          ),

          const Spacer(),

          // RIGHT SIDE GLASSES
          Row(
            children: List.generate(
              maxGlasses,
                  (index) => Padding(
                padding: const EdgeInsets.symmetric(horizontal: 3),
                child: AnimatedWaterGlass(
                  filled: index < waterGlasses,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }



  // ---------------- SLEEP TRACKER ----------------
  Widget _sleepTrackerCard() {
    return _dashboardCard(
      child: Column(
        children: [
          const Text(
            'Sleep',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 20),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _sleepTimeTile(
                icon: Icons.nightlight_round,
                label: 'Bedtime',
                time: _bedTime,
                onTap: () => _pickTime(true),
              ),
              _sleepTimeTile(
                icon: Icons.wb_sunny,
                label: 'Wake Time',
                time: _wakeTime,
                onTap: () => _pickTime(false),
              ),
            ],
          ),

          const SizedBox(height: 20),

          Text(
            _sleepDuration == null
                ? 'Sleep Hours - 0h 0m'
                : 'Sleep Hours - ${_sleepDuration!.inHours}h ${_sleepDuration!.inMinutes.remainder(60)}m',
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),

          const SizedBox(height: 20),

          SizedBox(
            width: double.infinity,
            height: 46,
            child: ElevatedButton(
              onPressed: (_bedTime != null && _wakeTime != null) ? () {} : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange
,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: const Text(
                'TRACK SLEEP',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _sleepTimeTile({
    required IconData icon,
    required String label,
    required TimeOfDay? time,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Column(
        children: [
          Icon(icon, size: 28, color: Colors.purple),
          const SizedBox(height: 6),
          Text(label),
          const SizedBox(height: 6),
          Text(
            time == null ? '--:--' : time.format(context),
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          const Text(
            'Tap to change',
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
        ],
      ),
    );
  }

  // ---------------- HABIT TRACKER ----------------
  Widget _habitTrackerCard() {
    return _dashboardCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Habit Tracker',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 12),

          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: _selectedHabits.map((habit) {
              return Chip(
                label: Text(habit),
                backgroundColor: const Color(0xFFFFEFE6),
                labelStyle: const TextStyle(
                  color: Colors.orange,
                  fontWeight: FontWeight.w500,
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }


  // ---------------- DAILY USAGE ----------------
  Widget _dailyUsageCard() {
    return _dashboardCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Daily Usage',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 14),

          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.5,
            children: [
              _UsageTile(title: 'Log Meal'),
              _UsageTile(title: 'Log Workout'),
              _UsageTile(title: 'Log Weight'),
              _UsageTile(title: 'Ask Coach', premium: true),
            ],
          ),
        ],
      ),
    );
  }
}

// ---------------- HABIT CHIP ----------------
class _HabitChip extends StatefulWidget {
  final String label;
  const _HabitChip({required this.label});

  @override
  State<_HabitChip> createState() => _HabitChipState();
}

class _HabitChipState extends State<_HabitChip> {
  bool selected = false;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => setState(() => selected = !selected),
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFFE6F7EC) : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: selected ? Colors.orange
 : Colors.grey.shade300,
          ),
        ),
        child: Text(
          widget.label,
          style: TextStyle(
            fontSize: 13,
            color: selected ? Colors.orange
 : Colors.black,
          ),
        ),
      ),
    );
  }
}

// ---------------- USAGE TILE ----------------
class _UsageTile extends StatelessWidget {
  final String title;
  final bool premium;

  const _UsageTile({
    required this.title,
    this.premium = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(title, textAlign: TextAlign.center),
          if (premium) ...[
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: const Color(0xFFE6F7EC),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text(
                'Premium Feature',
                style: TextStyle(fontSize: 11, color: Colors.orange
),
              ),
            ),
          ],
        ],
      ),
    );
  }
}


class AnimatedWaterGlass extends StatelessWidget {
  final bool filled;

  const AnimatedWaterGlass({super.key, required this.filled});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 26,
      height: 40,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          // Water fill
          AnimatedContainer(
            duration: const Duration(milliseconds: 500),
            curve: Curves.easeOut,
            width: 18,
            height: filled ? 28 : 0,
            decoration: BoxDecoration(
              color: Colors.blue.withOpacity(0.7),
              borderRadius: const BorderRadius.vertical(
                bottom: Radius.circular(4),
              ),
            ),
          ),

          // Glass outline
          Container(
            width: 22,
            height: 34,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade400, width: 1.5),
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(4),
                bottom: Radius.circular(6),
              ),
              color: Colors.white.withOpacity(0.3),
            ),
          ),

          // Glass rim
          Positioned(
            top: 0,
            child: Container(
              width: 24,
              height: 4,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade400, width: 1.5),
                borderRadius: BorderRadius.circular(6),
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
