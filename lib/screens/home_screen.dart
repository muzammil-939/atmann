import 'package:flutter/material.dart';

import 'healer_reg_screens/healer_registration_flow.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final hPad = screenWidth > 420 ? 32.0 : 24.0;

    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: hPad, vertical: 80),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // "Begin Your Healing Journey" pill badge
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: const Color(0xFFF3FAF6),
                borderRadius: BorderRadius.circular(30),
                border: Border.all(color: const Color(0xFFD1F0E0), width: 1),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: const [
                  Icon(Icons.auto_awesome, size: 14, color: Color(0xFF2ECC71)),
                  SizedBox(width: 6),
                  Text(
                    'Begin Your Healing Journey',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF374151),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),

            // "Find Balance."
            const Text(
              'Find Balance.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 38,
                fontWeight: FontWeight.w700,
                color: Color(0xFF111827),
                height: 1.15,
              ),
            ),

            // "Find Healing." in green
            const Text(
              'Find Healing.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 38,
                fontWeight: FontWeight.w700,
                color: Color(0xFF2ECC71),
                height: 1.15,
              ),
            ),

            const SizedBox(height: 20),

            // Description
            const Text(
              'Connect with certified Reiki practitioners and experience the transformative power of energy healing.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 15,
                color: Color(0xFF6B7280),
                height: 1.6,
              ),
            ),

            const SizedBox(height: 60),

            // Find a Healer button
            SizedBox(
              width: screenWidth * 0.5,
              height: 54,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacementNamed(context, '/find_healers');
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2ECC71),
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Text(
                      'Find a Healer',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(width: 8),
                    Icon(Icons.arrow_forward, size: 18),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 14),

            // Become a Healer button
            SizedBox(
              width: screenWidth * 0.5,
              height: 54,
              child: OutlinedButton(
                onPressed: () {
                  // In your router or navigator:
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => HealerRegistrationFlow(
                        onComplete: () => Navigator.pushReplacementNamed(
                          context,
                          '/home_screen',
                        ),
                      ),
                    ),
                  );
                },
                style: OutlinedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: const Color(0xFF111827),
                  side: const BorderSide(color: Color(0xFFE5E7EB), width: 1.5),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                  elevation: 0,
                ),
                child: const Text(
                  'Become a Healer',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
