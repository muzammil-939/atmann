import 'package:flutter/material.dart';

class OnboardingStep1Screen extends StatelessWidget {
  final VoidCallback onContinue;
  final VoidCallback onBack;

  const OnboardingStep1Screen({
    super.key,
    required this.onContinue,
    required this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFFFFBF0), Color(0xFFFFF0E6), Color(0xFFFDE8F0)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 16),

              // Step indicator
              _StepIndicator(currentStep: 1),

              const SizedBox(height: 20),

              // Card
              Expanded(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: size.width * 0.05),
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.06),
                          blurRadius: 20,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(28),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Spacer(),

                          // Icon
                          Container(
                            width: 80,
                            height: 80,
                            decoration: const BoxDecoration(
                              gradient: LinearGradient(
                                colors: [Color(0xFFFFF3CC), Color(0xFFFFD9B0)],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              shape: BoxShape.circle,
                            ),
                            child: const Center(
                              child: Icon(
                                Icons.auto_awesome,
                                color: Color(0xFFB8860B),
                                size: 32,
                              ),
                            ),
                          ),

                          const SizedBox(height: 24),

                          // Welcome text
                          const Text(
                            'Welcome to Your',
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w400,
                              color: Color(0xFF2A2A2A),
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            'Healing Journey',
                            style: TextStyle(
                              fontSize: 26,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFFE8750A),
                            ),
                            textAlign: TextAlign.center,
                          ),

                          const SizedBox(height: 20),

                          // Description
                          const Text(
                            'Reiki is a gentle, powerful healing practice that promotes balance and well-being. Let\'s personalize your experience.',
                            style: TextStyle(
                              fontSize: 15,
                              color: Color(0xFF666666),
                              height: 1.6,
                            ),
                            textAlign: TextAlign.center,
                          ),

                          const SizedBox(height: 28),

                          // Tags row
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: const [
                              _TagChip(
                                icon: Icons.favorite_border,
                                label: 'Gentle',
                                color: Color(0xFFE84D6A),
                              ),
                              SizedBox(width: 20),
                              _TagChip(
                                icon: Icons.wb_sunny_outlined,
                                label: 'Healing',
                                color: Color(0xFFFF9500),
                              ),
                              SizedBox(width: 20),
                              _TagChip(
                                icon: Icons.nightlight_round,
                                label: 'Peaceful',
                                color: Color(0xFF7B68EE),
                              ),
                            ],
                          ),

                          const Spacer(),

                          // Continue button
                          Align(
                            alignment: Alignment.centerRight,
                            child: SizedBox(
                              height: 50,
                              child: DecoratedBox(
                                decoration: BoxDecoration(
                                  gradient: const LinearGradient(
                                    colors: [
                                      Color(0xFFFF8C00),
                                      Color(0xFFE8445A),
                                    ],
                                  ),
                                  borderRadius: BorderRadius.circular(25),
                                ),
                                child: ElevatedButton(
                                  onPressed: onContinue,
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.transparent,
                                    shadowColor: Colors.transparent,
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 28,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(25),
                                    ),
                                  ),
                                  child: const Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        'Continue',
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600,
                                          color: Colors.white,
                                        ),
                                      ),
                                      SizedBox(width: 8),
                                      Icon(
                                        Icons.arrow_forward,
                                        color: Colors.white,
                                        size: 18,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(height: 8),
                        ],
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}

class _TagChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  const _TagChip({
    required this.icon,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: color, size: 16),
        const SizedBox(width: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 13,
            color: Colors.grey[700],
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

// ── Shared Step Indicator Widget ──────────────────────────────────────────────

class _StepIndicator extends StatelessWidget {
  final int currentStep; // 1-based

  const _StepIndicator({required this.currentStep});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          Row(
            children: List.generate(4, (i) {
              final step = i + 1;
              final isDone = step < currentStep;
              final isCurrent = step == currentStep;
              return Expanded(
                child: Row(
                  children: [
                    // Circle
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: isDone
                            ? const Color(0xFFFFA500)
                            : isCurrent
                            ? Colors.white
                            : const Color(0xFFE0E0E0),
                        border: isCurrent
                            ? Border.all(
                                color: const Color(0xFFFFA500),
                                width: 2,
                              )
                            : null,
                      ),
                      child: Center(
                        child: isDone
                            ? const Icon(
                                Icons.check,
                                color: Colors.white,
                                size: 18,
                              )
                            : Text(
                                '$step',
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold,
                                  color: isCurrent
                                      ? const Color(0xFFFFA500)
                                      : const Color(0xFF999999),
                                ),
                              ),
                      ),
                    ),
                    // Line (not after last)
                    if (step < 4)
                      Expanded(
                        child: Container(
                          height: 1.5,
                          color: step < currentStep
                              ? const Color(0xFFFFA500)
                              : const Color(0xFFE0E0E0),
                        ),
                      ),
                  ],
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}
