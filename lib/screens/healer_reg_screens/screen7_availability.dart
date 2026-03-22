import 'package:flutter/material.dart';

class AvailabilityScreen extends StatefulWidget {
  final VoidCallback onComplete;
  final VoidCallback onBack;

  const AvailabilityScreen({
    super.key,
    required this.onComplete,
    required this.onBack,
  });

  @override
  State<AvailabilityScreen> createState() => _AvailabilityScreenState();
}

class _DaySchedule {
  bool enabled;
  int startHour;
  int startMinute;
  int endHour;
  int endMinute;

  _DaySchedule({
    this.enabled = false,
    this.startHour = 9,
    this.startMinute = 0,
    this.endHour = 17,
    this.endMinute = 0,
  });
}

class _AvailabilityScreenState extends State<AvailabilityScreen> {
  final List<String> _days = [
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday',
  ];
  late List<_DaySchedule> _schedules;

  // For the custom time picker overlay
  String? _activePickerDay;
  String? _activePickerType; // 'start' or 'end', 'hour' or 'minute'
  bool _showHourPicker = false;
  bool _showMinutePicker = false;
  bool _isStartTime = true;
  int _activeDayIndex = 0;

  @override
  void initState() {
    super.initState();
    _schedules = List.generate(7, (_) => _DaySchedule());
    _schedules[0].enabled = true; // Monday enabled by default
  }

  String _formatTime(int hour, int minute) {
    return '${hour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')}';
  }

  void _showTimePicker(int dayIndex, bool isStart, bool isHour) {
    setState(() {
      _activeDayIndex = dayIndex;
      _isStartTime = isStart;
      _showHourPicker = isHour;
      _showMinutePicker = !isHour;
    });
  }

  void _closeTimePicker() {
    setState(() {
      _showHourPicker = false;
      _showMinutePicker = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _closeTimePicker,
      child: Scaffold(
        backgroundColor: const Color(0xFFF0F0FF),
        body: SafeArea(
          child: Stack(
            children: [
              Column(
                children: [
                  _StepIndicator(currentStep: 7, totalSteps: 7),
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
                              const SizedBox(height: 4),
                              const Text(
                                'Define your offerings',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Color(0xFF888899),
                                ),
                              ),
                              const SizedBox(height: 20),
                              ...List.generate(
                                _days.length,
                                (i) => _buildDayRow(i),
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
                                      style: TextStyle(
                                        color: Color(0xFF888899),
                                      ),
                                    ),
                                  ),
                                  const Spacer(),
                                  ElevatedButton(
                                    onPressed: widget.onComplete,
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: const Color(0xFF6B4EFF),
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 20,
                                        vertical: 14,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(30),
                                      ),
                                    ),
                                    child: Row(
                                      children: const [
                                        Text(
                                          'Complete Setup',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                        SizedBox(width: 6),
                                        Icon(
                                          Icons.auto_awesome,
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
              // Time picker overlay
              if (_showHourPicker || _showMinutePicker)
                Positioned.fill(
                  child: GestureDetector(
                    onTap: _closeTimePicker,
                    child: Container(color: Colors.transparent),
                  ),
                ),
              if (_showHourPicker || _showMinutePicker)
                _buildTimePickerDropdown(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDayRow(int index) {
    final schedule = _schedules[index];
    return GestureDetector(
      onTap: () {
        setState(() => schedule.enabled = !schedule.enabled);
        _closeTimePicker();
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: schedule.enabled
              ? const Color(0xFFF0EEFF)
              : const Color(0xFFF7F7FA),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: schedule.enabled
                ? const Color(0xFF6B4EFF)
                : const Color(0xFFE5E5EE),
            width: schedule.enabled ? 1.5 : 1,
          ),
        ),
        child: Row(
          children: [
            SizedBox(
              width: 20,
              height: 20,
              child: Checkbox(
                value: schedule.enabled,
                onChanged: (v) {
                  setState(() => schedule.enabled = v ?? false);
                  _closeTimePicker();
                },
                activeColor: const Color(0xFF6B4EFF),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4),
                ),
                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                _days[index],
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  color: schedule.enabled
                      ? const Color(0xFF1A1A2E)
                      : const Color(0xFF888899),
                ),
              ),
            ),
            if (schedule.enabled) ...[
              GestureDetector(
                onTap: () {
                  _showTimePicker(index, true, true);
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: const Color(0xFFCCCCEE)),
                  ),
                  child: Row(
                    children: [
                      Text(
                        _formatTime(schedule.startHour, schedule.startMinute),
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(width: 4),
                      const Icon(
                        Icons.access_time,
                        size: 14,
                        color: Color(0xFF888899),
                      ),
                    ],
                  ),
                ),
              ),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 6),
                child: Text(
                  'to',
                  style: TextStyle(fontSize: 13, color: Color(0xFF888899)),
                ),
              ),
              GestureDetector(
                onTap: () {
                  _showTimePicker(index, false, true);
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: const Color(0xFFCCCCEE)),
                  ),
                  child: Row(
                    children: [
                      Text(
                        _formatTime(schedule.endHour, schedule.endMinute),
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(width: 4),
                      const Icon(
                        Icons.access_time,
                        size: 14,
                        color: Color(0xFF888899),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildTimePickerDropdown() {
    final schedule = _schedules[_activeDayIndex];
    final currentHour = _isStartTime ? schedule.startHour : schedule.endHour;
    final currentMinute = _isStartTime
        ? schedule.startMinute
        : schedule.endMinute;

    return Positioned(
      left: 24,
      right: 24,
      top: 160 + (_activeDayIndex * 58),
      child: Material(
        elevation: 8,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          height: 220,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFFE0E0EE)),
          ),
          child: Row(
            children: [
              // Hours column
              Expanded(
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: const Text(
                        'H',
                        style: TextStyle(
                          fontSize: 11,
                          color: Color(0xFF888899),
                        ),
                      ),
                    ),
                    Expanded(
                      child: ListView.builder(
                        itemCount: 24,
                        itemBuilder: (context, i) {
                          final isSelected = i == currentHour;
                          return GestureDetector(
                            onTap: () {
                              setState(() {
                                if (_isStartTime) {
                                  schedule.startHour = i;
                                } else {
                                  schedule.endHour = i;
                                }
                                _showHourPicker = false;
                                _showMinutePicker = true;
                              });
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 8),
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? const Color(0xFF6B4EFF)
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              margin: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 2,
                              ),
                              child: Center(
                                child: Text(
                                  i.toString().padLeft(2, '0'),
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: isSelected
                                        ? FontWeight.bold
                                        : FontWeight.normal,
                                    color: isSelected
                                        ? Colors.white
                                        : const Color(0xFF333355),
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
              Container(width: 1, color: const Color(0xFFEEEEFF)),
              // Minutes column
              Expanded(
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: const Text(
                        'M',
                        style: TextStyle(
                          fontSize: 11,
                          color: Color(0xFF888899),
                        ),
                      ),
                    ),
                    Expanded(
                      child: ListView.builder(
                        itemCount: 12,
                        itemBuilder: (context, i) {
                          final minute = i * 5;
                          final isSelected = minute == currentMinute;
                          return GestureDetector(
                            onTap: () {
                              setState(() {
                                if (_isStartTime) {
                                  schedule.startMinute = minute;
                                } else {
                                  schedule.endMinute = minute;
                                }
                                _closeTimePicker();
                              });
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 8),
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? const Color(0xFF6B4EFF)
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              margin: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 2,
                              ),
                              child: Center(
                                child: Text(
                                  minute.toString().padLeft(2, '0'),
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: isSelected
                                        ? FontWeight.bold
                                        : FontWeight.normal,
                                    color: isSelected
                                        ? Colors.white
                                        : const Color(0xFF333355),
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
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
