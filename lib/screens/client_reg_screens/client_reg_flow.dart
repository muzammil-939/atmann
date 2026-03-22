import 'package:atmann/screens/client_reg_screens/screen0_complete_profile.dart';
import 'package:atmann/screens/client_reg_screens/screen1_healing_journey.dart';
import 'package:atmann/screens/client_reg_screens/screen2_about_you.dart';
import 'package:atmann/screens/client_reg_screens/screen3_your_goals.dart';
import 'package:atmann/screens/client_reg_screens/screen4_preferences.dart';
import 'package:flutter/material.dart';

// ─────────────────────────────────────────────────────────────────────────────
// HOW TO LAUNCH THIS FLOW (e.g. from a button in your existing screen)
//
// onPressed: () {
//   Navigator.push(
//     context,
//     MaterialPageRoute(
//       builder: (_) => ClientRegistrationFlow(
//         onComplete: () => Navigator.pushReplacementNamed(
//           context,
//           '/home_screen',
//         ),
//       ),
//     ),
//   );
// },
// ─────────────────────────────────────────────────────────────────────────────

class ClientRegistrationFlow extends StatefulWidget {
  final VoidCallback? onComplete;

  const ClientRegistrationFlow({super.key, this.onComplete});

  @override
  State<ClientRegistrationFlow> createState() => _ClientRegistrationFlowState();
}

class _ClientRegistrationFlowState extends State<ClientRegistrationFlow> {
  int _currentStep = 0;

  void _next() {
    if (_currentStep < 4) {
      setState(() => _currentStep++);
    } else {
      widget.onComplete?.call();
    }
  }

  void _back() {
    if (_currentStep > 0) {
      setState(() => _currentStep--);
    }
  }

  @override
  Widget build(BuildContext context) {
    switch (_currentStep) {
      case 0:
        return CompleteProfileScreen(onContinue: _next);
      case 1:
        return OnboardingStep1Screen(onContinue: _next, onBack: _back);
      case 2:
        return OnboardingStep2Screen(onContinue: _next, onBack: _back);
      case 3:
        return OnboardingStep3Screen(onContinue: _next, onBack: _back);
      case 4:
        return OnboardingStep4Screen(onComplete: _next, onBack: _back);
      default:
        return CompleteProfileScreen(onContinue: _next);
    }
  }
}
