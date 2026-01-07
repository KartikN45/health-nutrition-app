import 'package:flutter/material.dart';
import 'package:meal_plan/screens/main_shell.dart';

class ReferralSourceScreen extends StatefulWidget {
  const ReferralSourceScreen({super.key});

  @override
  State<ReferralSourceScreen> createState() => _ReferralSourceScreenState();
}

class _ReferralSourceScreenState extends State<ReferralSourceScreen> {
  final Map<String, bool> _sources = {
    'Family / Friends': false,
    'Instagram': false,
    'Facebook': false,
    'YouTube': false,
  };

  // ✅ NEW: validation getter
  bool get _hasSelection => _sources.values.any((v) => v);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FBF8),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Back
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ],
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    'How did you get to know about this app?',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  const SizedBox(height: 20),

                  ..._sources.keys.map(_buildOption),

                  const Spacer(),

                  // ✅ FIXED DONE BUTTON
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _hasSelection
                            ? Colors.orange
                            : Colors.orange.withValues(alpha: 0.4),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: _hasSelection ? _onNext : null,
                      child: const Text(
                        'Done',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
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

  // ---------------------------------------------------
  // Option Tile
  // ---------------------------------------------------
  Widget _buildOption(String title) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade400),
        borderRadius: BorderRadius.circular(8),
        color: Colors.white,
      ),
      child: CheckboxListTile(
        value: _sources[title],
        onChanged: (value) {
          setState(() {
            _sources[title] = value ?? false;
          });
        },
        title: Text(
          title,
          style: const TextStyle(fontSize: 14),
        ),
        controlAffinity: ListTileControlAffinity.leading,
        contentPadding: const EdgeInsets.symmetric(horizontal: 12),
      ),
    );
  }

  // ---------------------------------------------------
  // Next Action
  // ---------------------------------------------------
  void _onNext() {
    final selectedSources = _sources.entries
        .where((e) => e.value)
        .map((e) => e.key)
        .toList();

    debugPrint('Referral Sources: $selectedSources');

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => const MainShell(),
      ),
    );
  }
}
