import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:meal_plan/features/onboarding/dietary_preference.dart';

class BasicDetailsScreen extends StatefulWidget {
  const BasicDetailsScreen({super.key});

  @override
  State<BasicDetailsScreen> createState() => _BasicDetailsScreenState();
}

class _BasicDetailsScreenState extends State<BasicDetailsScreen> {
  // ---------------- CONTROLLERS ----------------
  final TextEditingController _nameCtrl = TextEditingController();
  final TextEditingController _weightCtrl = TextEditingController();
  final TextEditingController _heightCtrl = TextEditingController();
  final TextEditingController _cityCtrl = TextEditingController();

  String _gender = 'Male';
  DateTime? _dob;

  // ---------------- VALIDATION ----------------
  bool get _isFormValid {
    return _nameCtrl.text.trim().isNotEmpty &&
        _weightCtrl.text.trim().isNotEmpty &&
        _heightCtrl.text.trim().isNotEmpty &&
        _cityCtrl.text.trim().isNotEmpty &&
        _dob != null;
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
                    const SizedBox(height: 24),

                    // Logo
                    Center(
                      child: CircleAvatar(
                        radius: 22,
                        backgroundColor: Colors.orange,
                        child: Icon(
                          LucideIcons.leaf,
                          color: Colors.white,
                          size: 22,
                        ),
                      ),
                    ),

                    const SizedBox(height: 12),

                    // Progress
                    Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _stepDot(active: true),
                          _stepDot(),
                          _stepDot(),
                        ],
                      ),
                    ),

                    const SizedBox(height: 32),

                    const Text(
                      'Basic Details',
                      style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Tell us a bit about yourself',
                      style: TextStyle(color: Colors.grey),
                    ),

                    const SizedBox(height: 24),

                    _label('Full Name'),
                    _inputField(
                      controller: _nameCtrl,
                      hint: 'Full name',
                      icon: LucideIcons.user,
                    ),

                    const SizedBox(height: 16),

                    _label('Gender'),
                    _dropdownField(),

                    const SizedBox(height: 16),

                    _label('Date of Birth'),
                    _dateField(context),

                    const SizedBox(height: 16),

                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _label('Weight (kg)'),
                              _inputField(
                                controller: _weightCtrl,
                                hint: '70',
                                icon: LucideIcons.scale,
                                keyboardType: TextInputType.number,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _label('Height (cm)'),
                              _inputField(
                                controller: _heightCtrl,
                                hint: '170',
                                icon: LucideIcons.ruler,
                                keyboardType: TextInputType.number,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),

                    _label('City'),
                    _inputField(
                      controller: _cityCtrl,
                      hint: 'City',
                      icon: LucideIcons.mapPin,
                    ),

                    const SizedBox(height: 32),

                    // NEXT BUTTON (VALIDATED)
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _isFormValid
                              ? Colors.orange
                              : Colors.grey.shade400,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        onPressed: _isFormValid
                            ? () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                              const DietaryPreferenceScreen(),
                            ),
                          );
                        }
                            : null,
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

  // ---------------- HELPERS ----------------

  Widget _label(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(
        text,
        style: const TextStyle(fontWeight: FontWeight.w500),
      ),
    );
  }

  Widget _inputField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      onChanged: (_) => setState(() {}),
      decoration: InputDecoration(
        hintText: hint,
        prefixIcon: Icon(icon, size: 16),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  Widget _dropdownField() {
    return DropdownButtonFormField<String>(
      value: _gender,
      items: const [
        DropdownMenuItem(value: 'Male', child: Text('Male')),
        DropdownMenuItem(value: 'Female', child: Text('Female')),
        DropdownMenuItem(value: 'Other', child: Text('Other')),
      ],
      onChanged: (value) => setState(() => _gender = value!),
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  Widget _dateField(BuildContext context) {
    return TextField(
      readOnly: true,
      decoration: InputDecoration(
        hintText: _dob == null
            ? 'Select date'
            : '${_dob!.day}/${_dob!.month}/${_dob!.year}',
        prefixIcon: const Icon(LucideIcons.calendar, size: 16),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
      ),
      onTap: () async {
        final picked = await showDatePicker(
          context: context,
          initialDate: DateTime(2000),
          firstDate: DateTime(1950),
          lastDate: DateTime.now(),
        );
        if (picked != null) {
          setState(() => _dob = picked);
        }
      },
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
