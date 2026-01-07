import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'health_details_form_screen.dart';
import 'busy_schedule_screen.dart';

class HealthConditionScreen extends StatefulWidget {
  const HealthConditionScreen({super.key});

  @override
  State<HealthConditionScreen> createState() =>
      _HealthConditionScreenState();
}

class _HealthConditionScreenState extends State<HealthConditionScreen> {
  final Set<String> _selectedConditions = {};
  bool _confirmed = false;

  final List<_HealthOption> _options = const [
    _HealthOption('No Medical Condition', LucideIcons.sparkles),
    _HealthOption('Thyroid Disorder', LucideIcons.activity),
    _HealthOption('Diabetes / Pre-Diabetes', LucideIcons.droplet),
    _HealthOption('Blood Pressure', LucideIcons.zap),
    _HealthOption('Cholesterol', LucideIcons.pill),
    _HealthOption('PCOS / PCOD', LucideIcons.circle),
    _HealthOption('Fatty Liver', LucideIcons.flame),
    _HealthOption('Heart Disease', LucideIcons.heart),
    _HealthOption('Anemia', LucideIcons.droplet),
    _HealthOption('Gout', LucideIcons.alertTriangle),
    _HealthOption('Digestive Issues', LucideIcons.utensils),
    _HealthOption('Food Allergies', LucideIcons.apple),
    _HealthOption('Others', LucideIcons.fileText),
  ];

  bool get _noMedicalSelected =>
      _selectedConditions.contains('No Medical Condition');

  // ✅ FINAL GATE CHECK
  bool get _canProceed =>
      _confirmed && _selectedConditions.isNotEmpty;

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

                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_back),
                    ),

                    const SizedBox(height: 8),

                    Center(
                      child: CircleAvatar(
                        radius: 22,
                        backgroundColor: Colors.orange,
                        child: Icon(
                          LucideIcons.stethoscope,
                          color: Colors.white,
                          size: 22,
                        ),
                      ),
                    ),

                    const SizedBox(height: 12),

                    Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _stepDot(),
                          _stepDot(),
                          _stepDot(active: true),
                        ],
                      ),
                    ),

                    const SizedBox(height: 32),

                    const Text(
                      'Do you have any of the following\nhealth conditions?',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 6),
                    const Text(
                      'Select all that apply',
                      style: TextStyle(color: Colors.grey),
                    ),

                    const SizedBox(height: 24),

                    for (final option in _options) ...[
                      _healthTile(option),
                      const SizedBox(height: 12),
                    ],

                    const SizedBox(height: 16),

                    // Confirmation checkbox
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: Colors.grey.shade300),
                      ),
                      child: Row(
                        children: [
                          Checkbox(
                            value: _confirmed,
                            activeColor: Colors.orange,
                            onChanged: (value) {
                              setState(() {
                                _confirmed = value ?? false;
                              });
                            },
                          ),
                          const Expanded(
                            child: Text(
                              'I confirm the information provided is accurate '
                                  'to the best of my knowledge.',
                              style: TextStyle(fontSize: 13),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 24),

                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _canProceed
                              ? Colors.orange
                              : Colors.orange.withValues(alpha: 0.4),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        onPressed: _canProceed
                            ? () {
                          if (_noMedicalSelected) {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                const BusyScheduleScreen(),
                              ),
                            );
                          } else {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    HealthDetailsFormScreen(
                                      conditions:
                                      _selectedConditions.toList(),
                                    ),
                              ),
                            );
                          }
                        }
                            : null,
                        child: const Text(
                          'Complete Setup',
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

  // ---------------- TILE ----------------

  Widget _healthTile(_HealthOption option) {
    final bool isSelected =
    _selectedConditions.contains(option.title);

    final bool isNoMedical =
        option.title == 'No Medical Condition';

    final bool isDisabled =
        _noMedicalSelected && !isNoMedical;

    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: isDisabled
          ? null
          : () {
        setState(() {
          if (isSelected) {
            _selectedConditions.remove(option.title);
          } else {
            if (isNoMedical) {
              _selectedConditions.clear();
            } else {
              _selectedConditions
                  .remove('No Medical Condition');
            }
            _selectedConditions.add(option.title);
          }
        });
      },
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: isSelected
              ? const Color(0xFFE6F7EC)
              : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected
                ? Colors.orange
                : Colors.grey.shade300,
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
                  color: Colors.orange.withValues(alpha: 0.12),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  option.icon,
                  size: 20,
                  color: Colors.orange,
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
              isSelected
                  ? const Icon(Icons.check_circle,
                  color: Colors.orange)
                  : Icon(Icons.radio_button_unchecked,
                  color: Colors.grey.shade400),
            ],
          ),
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
        color: active ? Colors.orange : Colors.grey.shade300,
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}

// ---------------- MODEL ----------------

class _HealthOption {
  final String title;
  final IconData icon;

  const _HealthOption(this.title, this.icon);
}
