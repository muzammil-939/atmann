import 'package:flutter/material.dart';

class OnboardingStep3Screen extends StatefulWidget {
  final VoidCallback onContinue;
  final VoidCallback onBack;

  const OnboardingStep3Screen({
    super.key,
    required this.onContinue,
    required this.onBack,
  });

  @override
  State<OnboardingStep3Screen> createState() => _OnboardingStep3ScreenState();
}

class _OnboardingStep3ScreenState extends State<OnboardingStep3Screen> {
  final Set<int> _selected = {};

  final List<Map<String, dynamic>> _goals = [
    {'emoji': '🧘', 'label': 'Stress Relief'},
    {'emoji': '⚡', 'label': 'Energy Balance'},
    {'emoji': '💜', 'label': 'Emotional Healing'},
    {'emoji': '🌿', 'label': 'Physical Wellness'},
    {'emoji': '✨', 'label': 'Spiritual Growth'},
    {'emoji': '🌙', 'label': 'Better Sleep'},
  ];

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final canContinue = _selected.isNotEmpty;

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
              _StepIndicator(currentStep: 3),
              const SizedBox(height: 20),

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
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Your Goals',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF1A1A1A),
                            ),
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            'What brings you to Reiki?',
                            style: TextStyle(
                              fontSize: 14,
                              color: Color(0xFF888888),
                            ),
                          ),

                          const SizedBox(height: 24),

                          // Goals grid
                          Expanded(
                            child: GridView.builder(
                              physics: const NeverScrollableScrollPhysics(),
                              gridDelegate:
                                  const SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 2,
                                    mainAxisSpacing: 12,
                                    crossAxisSpacing: 12,
                                    childAspectRatio: 1.1,
                                  ),
                              itemCount: _goals.length,
                              itemBuilder: (context, i) {
                                final isSelected = _selected.contains(i);
                                return GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      if (isSelected) {
                                        _selected.remove(i);
                                      } else {
                                        _selected.add(i);
                                      }
                                    });
                                  },
                                  child: AnimatedContainer(
                                    duration: const Duration(milliseconds: 200),
                                    decoration: BoxDecoration(
                                      color: isSelected
                                          ? const Color(0xFFFFFBE6)
                                          : Colors.white,
                                      borderRadius: BorderRadius.circular(16),
                                      border: Border.all(
                                        color: isSelected
                                            ? const Color(0xFFDAA520)
                                            : const Color(0xFFE8E8E8),
                                        width: isSelected ? 1.5 : 1,
                                      ),
                                    ),
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          _goals[i]['emoji'],
                                          style: const TextStyle(fontSize: 30),
                                        ),
                                        const SizedBox(height: 10),
                                        Text(
                                          _goals[i]['label'],
                                          style: const TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w500,
                                            color: Color(0xFF2A2A2A),
                                          ),
                                          textAlign: TextAlign.center,
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),

                          const SizedBox(height: 16),

                          // Navigation
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              TextButton.icon(
                                onPressed: () => widget.onBack(),
                                icon: const Icon(
                                  Icons.arrow_back,
                                  size: 18,
                                  color: Color(0xFF666666),
                                ),
                                label: const Text(
                                  'Back',
                                  style: TextStyle(
                                    fontSize: 15,
                                    color: Color(0xFF666666),
                                  ),
                                ),
                              ),
                              SizedBox(
                                height: 50,
                                child: DecoratedBox(
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: canContinue
                                          ? [
                                              const Color(0xFFFF8C00),
                                              const Color(0xFFE8445A),
                                            ]
                                          : [
                                              const Color(0xFFFFD4A0),
                                              const Color(0xFFFFB8C0),
                                            ],
                                    ),
                                    borderRadius: BorderRadius.circular(25),
                                  ),
                                  child: ElevatedButton(
                                    onPressed: canContinue
                                        ? () {
                                            widget.onContinue();
                                          }
                                        : null,
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.transparent,
                                      shadowColor: Colors.transparent,
                                      disabledBackgroundColor:
                                          Colors.transparent,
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
                            ],
                          ),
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

// ── Shared Step Indicator Widget ──────────────────────────────────────────────

class _StepIndicator extends StatelessWidget {
  final int currentStep;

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
