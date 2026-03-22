import 'package:flutter/material.dart';

class ServicesScreen extends StatefulWidget {
  final VoidCallback onContinue;
  final VoidCallback onBack;

  const ServicesScreen({
    super.key,
    required this.onContinue,
    required this.onBack,
  });

  @override
  State<ServicesScreen> createState() => _ServicesScreenState();
}

class _Service {
  String name;
  int duration;
  double price;
  String description;

  _Service({
    required this.name,
    required this.duration,
    required this.price,
    required this.description,
  });
}

class _ServicesScreenState extends State<ServicesScreen> {
  final List<_Service> _services = [
    _Service(
      name: 'Introduction Ses',
      duration: 30,
      price: 45,
      description: 'A gentle introduction to Reiki healing',
    ),
    _Service(
      name: 'Standard Sessi',
      duration: 60,
      price: 85,
      description: 'Full Reiki healing session',
    ),
    _Service(
      name: 'Deep Healing S',
      duration: 90,
      price: 120,
      description: 'Extended session for deep healing work',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F0FF),
      body: SafeArea(
        child: Column(
          children: [
            _StepIndicator(currentStep: 5, totalSteps: 7),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Services',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1A1A2E),
                          ),
                        ),
                        const SizedBox(height: 8),

                        const SizedBox(height: 24),
                        ..._services.map(
                          (service) => _ServiceCard(service: service),
                        ),
                        const SizedBox(height: 28),
                        Row(
                          children: [
                            TextButton.icon(
                              onPressed: widget.onBack,
                              icon: const Icon(
                                Icons.arrow_back,
                                color: Color(0xFF888899),
                                size: 18,
                              ),
                              label: const Text(
                                'Back',
                                style: TextStyle(color: Color(0xFF888899)),
                              ),
                            ),
                            const Spacer(),
                            ElevatedButton(
                              onPressed: widget.onContinue,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF6B4EFF),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 28,
                                  vertical: 14,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(30),
                                ),
                              ),
                              child: Row(
                                children: const [
                                  Text(
                                    'Continue',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  SizedBox(width: 6),
                                  Icon(
                                    Icons.arrow_forward,
                                    color: Colors.white,
                                    size: 16,
                                  ),
                                ],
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
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

class _ServiceCard extends StatefulWidget {
  final _Service service;
  const _ServiceCard({required this.service});

  @override
  State<_ServiceCard> createState() => _ServiceCardState();
}

class _ServiceCardState extends State<_ServiceCard> {
  late TextEditingController _nameController;
  late TextEditingController _durationController;
  late TextEditingController _priceController;
  late TextEditingController _descController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.service.name);
    _durationController = TextEditingController(
      text: widget.service.duration.toString(),
    );
    _priceController = TextEditingController(
      text: widget.service.price.toStringAsFixed(0),
    );
    _descController = TextEditingController(text: widget.service.description);
  }

  InputDecoration _fieldDeco([String? hint]) => InputDecoration(
    hintText: hint,
    filled: true,
    fillColor: const Color(0xFFF7F7FF),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: BorderSide.none,
    ),
    contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
    isDense: true,
  );

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFF7F7FF),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE5E5F5)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                flex: 3,
                child: TextField(
                  controller: _nameController,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                  decoration: _fieldDeco(),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                flex: 2,
                child: TextField(
                  controller: _durationController,
                  keyboardType: TextInputType.number,
                  style: const TextStyle(fontSize: 13),
                  decoration: _fieldDeco(),
                ),
              ),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 6),
                child: Text(
                  'min',
                  style: TextStyle(fontSize: 12, color: Color(0xFF888899)),
                ),
              ),
              const Text(
                '\$',
                style: TextStyle(fontSize: 14, color: Color(0xFF444466)),
              ),
              const SizedBox(width: 4),
              Expanded(
                flex: 2,
                child: TextField(
                  controller: _priceController,
                  keyboardType: TextInputType.number,
                  style: const TextStyle(fontSize: 13),
                  decoration: _fieldDeco(),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          TextField(
            controller: _descController,
            style: const TextStyle(fontSize: 13, color: Color(0xFF555566)),
            decoration: _fieldDeco(),
          ),
        ],
      ),
    );
  }
}

class _StepIndicator extends StatelessWidget {
  final int currentStep;
  final int totalSteps;
  const _StepIndicator({required this.currentStep, required this.totalSteps});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: Row(
        children: List.generate(totalSteps, (index) {
          final step = index + 1;
          final isCompleted = step < currentStep;
          final isCurrent = step == currentStep;
          return Expanded(
            child: Row(
              children: [
                if (index > 0)
                  Expanded(
                    child: Container(
                      height: 2,
                      color: isCompleted
                          ? const Color(0xFF6B4EFF)
                          : const Color(0xFFDDDDEE),
                    ),
                  ),
                Container(
                  width: 30,
                  height: 30,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isCompleted ? const Color(0xFF6B4EFF) : Colors.white,
                    border: Border.all(
                      color: isCompleted || isCurrent
                          ? const Color(0xFF6B4EFF)
                          : const Color(0xFFCCCCDD),
                      width: 2,
                    ),
                  ),
                  child: Center(
                    child: isCompleted
                        ? const Icon(Icons.check, color: Colors.white, size: 14)
                        : Text(
                            '$step',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: isCurrent
                                  ? const Color(0xFF6B4EFF)
                                  : const Color(0xFFAAAAAA),
                            ),
                          ),
                  ),
                ),
                if (index < totalSteps - 1)
                  Expanded(
                    child: Container(
                      height: 2,
                      color: isCompleted
                          ? const Color(0xFF6B4EFF)
                          : const Color(0xFFDDDDEE),
                    ),
                  ),
              ],
            ),
          );
        }),
      ),
    );
  }
}
