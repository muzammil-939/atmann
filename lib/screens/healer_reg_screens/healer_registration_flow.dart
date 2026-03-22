import 'package:atmann/screens/healer_reg_screens/screen1_welcome.dart';
import 'package:atmann/screens/healer_reg_screens/screen2_profile.dart';
import 'package:atmann/screens/healer_reg_screens/screen3_expertise.dart';
import 'package:atmann/screens/healer_reg_screens/screen4_verification.dart';
import 'package:atmann/screens/healer_reg_screens/screen5_services.dart';
import 'package:atmann/screens/healer_reg_screens/screen6_policies.dart';
import 'package:atmann/screens/healer_reg_screens/screen7_availability.dart';
import 'package:flutter/material.dart';

class HealerRegistrationFlow extends StatefulWidget {
  final VoidCallback? onComplete;

  const HealerRegistrationFlow({super.key, this.onComplete});

  @override
  State<HealerRegistrationFlow> createState() => _HealerRegistrationFlowState();
}

class _HealerRegistrationFlowState extends State<HealerRegistrationFlow> {
  int _currentStep = 1;

  void _next() {
    if (_currentStep < 7) {
      setState(() => _currentStep++);
    } else {
      widget.onComplete?.call();
    }
  }

  void _back() {
    if (_currentStep > 1) {
      setState(() => _currentStep--);
    }
  }

  @override
  Widget build(BuildContext context) {
    switch (_currentStep) {
      case 1:
        return WelcomeScreen(onContinue: _next);
      case 2:
        return ProfileScreen(onContinue: _next, onBack: _back);
      case 3:
        return ExpertiseScreen(onContinue: _next, onBack: _back);
      case 4:
        return VerificationScreen(onContinue: _next, onBack: _back);
      case 5:
        return ServicesScreen(onContinue: _next, onBack: _back);
      case 6:
        return PoliciesScreen(onContinue: _next, onBack: _back);
      case 7:
        return AvailabilityScreen(onComplete: _next, onBack: _back);
      default:
        return WelcomeScreen(onContinue: _next);
    }
  }
}
