import 'package:flutter/material.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedTab = 0; // 0 = Upcoming, 1 = History

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        color: Color(0xFFFAF7F2),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Welcome Header
            _buildWelcomeHeader(),
            const SizedBox(height: 28),

            // Book a Session Card
            _buildActionCard(
              icon: Icons.calendar_today_rounded,
              iconBgColor: const Color(0xFFFFF0E0),
              iconColor: const Color(0xFFE8833A),
              title: 'Book a Session',
              subtitle: 'Find a healer and schedule',
            ),
            const SizedBox(height: 12),

            // View Packages Card
            _buildActionCard(
              icon: Icons.auto_awesome,
              iconBgColor: const Color(0xFFEEECFF),
              iconColor: const Color(0xFF7C6FC4),
              title: 'View Packages',
              subtitle: 'Save with session bundles',
            ),
            const SizedBox(height: 24),

            // Create Your Wellness Journey Banner
            _buildWellnessJourneyBanner(),
            const SizedBox(height: 24),

            // Personalized For You Card
            _buildPersonalizedCard(),
            const SizedBox(height: 24),

            // Sessions Tabs
            _buildSessionTabs(),
            const SizedBox(height: 24),

            // No Upcoming Sessions
            _buildNoSessionsState(),
          ],
        ),
      ),
    );
  }

  Widget _buildWelcomeHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Text(
              'Welcome back,\nMuzammil ',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1A1A1A),
                height: 1.25,
              ),
            ),
            const Text('✨', style: TextStyle(fontSize: 26)),
          ],
        ),
        const SizedBox(height: 4),
        const Text(
          'Manage your healing sessions',
          style: TextStyle(
            fontSize: 14,
            color: Color(0xFF888888),
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }

  Widget _buildActionCard({
    required IconData icon,
    required Color iconBgColor,
    required Color iconColor,
    required String title,
    required String subtitle,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: iconBgColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: iconColor, size: 22),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF1A1A1A),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Color(0xFF888888),
                  ),
                ),
              ],
            ),
          ),
          const Icon(
            Icons.arrow_forward_ios,
            size: 16,
            color: Color(0xFFAAAAAA),
          ),
        ],
      ),
    );
  }

  Widget _buildWellnessJourneyBanner() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
      decoration: BoxDecoration(
        color: const Color(0xFFEEECFF),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: const BoxDecoration(
              color: Color(0xFF7C6FC4),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.auto_awesome,
              color: Colors.white,
              size: 28,
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Create Your Wellness Journey',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1A1A1A),
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Get a personalized 3-month healing\nplan tailored to your goals and\nexperience',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 13,
              color: Color(0xFF555555),
              height: 1.5,
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(
                Icons.auto_awesome,
                size: 16,
                color: Colors.white,
              ),
              label: const Text(
                'Generate My Journey',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF5B4FC4),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 0,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPersonalizedCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFF0E8D8), width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Personalized For You header
          Row(
            children: const [
              Text('✨', style: TextStyle(fontSize: 18)),
              SizedBox(width: 6),
              Text(
                'Personalized For You',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFFE8833A),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Recommended Sessions
          Row(
            children: const [
              Icon(Icons.favorite_border, size: 18, color: Color(0xFF555555)),
              SizedBox(width: 6),
              Text(
                'Recommended Sessions',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF1A1A1A),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Session Cards
          _buildSessionCard(
            title: 'Remote Reiki Energy Session',
            description:
                'A guided session focused on channeling healing energy to enhance your vitality and overall energy levels.',
          ),
          const SizedBox(height: 10),
          _buildSessionCard(
            title: 'Guided Chakra Cleansing Session',
            description:
                'This session will target your energy centers to help unblock and balance energy flow, promoting uplifting energy and well-being.',
          ),
          const SizedBox(height: 10),
          _buildSessionCard(
            title: 'Meditation with Reiki Integration',
            description:
                'Incorporating Reiki energy into meditation can deepen your relaxation and help boost your energy by aligning your mind and body.',
          ),
          const SizedBox(height: 20),

          // Find a Healer Button
          SizedBox(
            width: double.infinity,
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFFF0A040), Color(0xFFE85050)],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shadowColor: Colors.transparent,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Text(
                      'Find a Healer',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(width: 8),
                    Icon(Icons.arrow_forward, color: Colors.white, size: 18),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),

          // Look For These Qualities
          Row(
            children: const [
              Icon(Icons.person_outline, size: 18, color: Color(0xFF555555)),
              SizedBox(width: 6),
              Text(
                'Look For These Qualities',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF1A1A1A),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _buildQualityChip('Compassionate and empathetic'),
          const SizedBox(height: 8),
          _buildQualityChip('Experienced in remote healing techniques'),
          const SizedBox(height: 8),
          _buildQualityChip('Good communicator'),
          const SizedBox(height: 8),
          _buildQualityChip('Able to create a safe and supportive environment'),
          const SizedBox(height: 24),

          // Wellness Tips
          Row(
            children: const [
              Text('✨', style: TextStyle(fontSize: 18)),
              SizedBox(width: 6),
              Text(
                'Wellness Tips',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF1A1A1A),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _buildWellnessTip(
            'Stay hydrated, as water helps in the energy flow within the body',
          ),
          const SizedBox(height: 10),
          _buildWellnessTip(
            'Incorporate daily stretching or gentle movements to keep your energy pathways open',
          ),
          const SizedBox(height: 10),
          _buildWellnessTip(
            'Practice deep breathing exercises to encourage relaxation and boost your energy levels',
          ),
        ],
      ),
    );
  }

  Widget _buildSessionCard({
    required String title,
    required String description,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFFAF7F2),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFEEE8DA), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Color(0xFF1A1A1A),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            description,
            style: const TextStyle(
              fontSize: 13,
              color: Color(0xFF666666),
              height: 1.45,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQualityChip(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFEEECFF),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 13,
          color: Color(0xFF5B4FC4),
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _buildWellnessTip(String tip) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.only(top: 1),
          child: Text('✨', style: TextStyle(fontSize: 15)),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            tip,
            style: const TextStyle(
              fontSize: 13,
              color: Color(0xFF444444),
              height: 1.5,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSessionTabs() {
    return Row(
      children: [
        _buildTab('Upcoming (0)', 0),
        const SizedBox(width: 12),
        _buildTab('History (0)', 1),
      ],
    );
  }

  Widget _buildTab(String label, int index) {
    final isSelected = _selectedTab == index;
    return GestureDetector(
      onTap: () => setState(() => _selectedTab = index),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFF0A040) : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            if (!isSelected) ...[
              const Icon(Icons.history, size: 16, color: Color(0xFF888888)),
              const SizedBox(width: 4),
            ],
            Text(
              label,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: isSelected ? Colors.white : const Color(0xFF888888),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNoSessionsState() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Column(
          children: [
            const SizedBox(height: 32),
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: const Color(0xFFEEEEEE),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Icon(
                Icons.calendar_month_outlined,
                size: 32,
                color: Color(0xFFAAAAAA),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'No upcoming sessions',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w600,
                color: Color(0xFF1A1A1A),
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Ready to book your next healing session?',
              style: TextStyle(fontSize: 13, color: Color(0xFF888888)),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/find_healers');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFF0A040),
                padding: const EdgeInsets.symmetric(
                  horizontal: 32,
                  vertical: 14,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24),
                ),
                elevation: 0,
              ),
              child: const Text(
                'Find a Healer',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ],
    );
  }
}
