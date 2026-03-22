import 'package:flutter/material.dart';

// ─── Model ───────────────────────────────────────────────────────────────────

class PricingPlan {
  final String title;
  final String subtitle;
  final double price;
  final String? savingLabel;
  final String sessionInfo;
  final List<String> features;
  final String buttonLabel;
  final bool isPopular;

  const PricingPlan({
    required this.title,
    required this.subtitle,
    required this.price,
    this.savingLabel,
    required this.sessionInfo,
    required this.features,
    required this.buttonLabel,
    this.isPopular = false,
  });
}

const List<PricingPlan> pricingPlans = [
  PricingPlan(
    title: 'Single Session',
    subtitle: 'Perfect for first-timers',
    price: 85,
    sessionInfo: '1 sessions • 60 min each',
    features: [
      'One 60-minute session',
      'Pre-session consultation',
      'Personalized healing approach',
      'Post-session guidance',
    ],
    buttonLabel: 'Choose Single Session',
  ),
  PricingPlan(
    title: 'Healing Journey',
    subtitle: 'Most popular choice',
    price: 299,
    savingLabel: 'Save 12%',
    sessionInfo: '4 sessions • 60 min each',
    features: [
      'Four 60-minute sessions',
      'Comprehensive wellness plan',
      'Priority scheduling',
      'Email support between sessions',
      'Progress tracking',
    ],
    buttonLabel: 'Choose Healing Journey',
    isPopular: true,
  ),
  PricingPlan(
    title: 'Transformation',
    subtitle: 'Deep healing experience',
    price: 549,
    savingLabel: 'Save 19%',
    sessionInfo: '8 sessions • 60 min each',
    features: [
      'Eight 60-minute sessions',
      'Personalized healing protocol',
      'Flexible scheduling',
      'Unlimited email support',
      'Two bonus 30-min check-ins',
      'Crystal healing included',
    ],
    buttonLabel: 'Choose Transformation',
  ),
];

// ─── Screen ───────────────────────────────────────────────────────────────────

class PricingScreen extends StatefulWidget {
  const PricingScreen({super.key});

  @override
  State<PricingScreen> createState() => _PricingScreenState();
}

class _PricingScreenState extends State<PricingScreen> {
  int _expandedFaq = -1;

  static const Color _primaryOrange = Color(0xFFE8803A);
  static const Color _gradientStart = Color(0xFFFF9A3C);
  static const Color _gradientEnd = Color(0xFFE8443A);
  static const Color _bgColor = Color(0xFFFAF7F2);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgColor,
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildHeader(),
            _buildPricingCards(),
            _buildEverySessionIncludes(),
            _buildFAQ(),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 60, 24, 24),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              Icon(Icons.auto_awesome, color: _primaryOrange, size: 14),
              SizedBox(width: 6),
              Text(
                'Simple, Transparent Pricing',
                style: TextStyle(
                  color: _primaryOrange,
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 0.3,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          RichText(
            textAlign: TextAlign.center,
            text: const TextSpan(
              children: [
                TextSpan(
                  text: 'Invest in Your ',
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF1A1A1A),
                    fontFamily: 'Georgia',
                  ),
                ),
                TextSpan(
                  text: 'Wellness',
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.w800,
                    color: _primaryOrange,
                    fontFamily: 'Georgia',
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            "Choose the healing journey that's right for you",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              color: Color(0xFF888888),
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPricingCards() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          _buildTransformationCard(),
          const SizedBox(height: 16),
          _buildSingleSessionCard(),
          const SizedBox(height: 16),
          _buildHealingJourneyCard(),
          const SizedBox(height: 32),
        ],
      ),
    );
  }

  Widget _buildTransformationCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.07),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Center(
            child: Text(
              'Transformation',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: Color(0xFF1A1A1A),
              ),
            ),
          ),
          const SizedBox(height: 4),
          const Center(
            child: Text(
              'Deep healing experience',
              style: TextStyle(fontSize: 13, color: Color(0xFF888888)),
            ),
          ),
          const SizedBox(height: 16),
          const Center(
            child: Text(
              '\$549',
              style: TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.w800,
                color: Color(0xFF1A1A1A),
              ),
            ),
          ),
          const Center(
            child: Text(
              'Save 19%',
              style: TextStyle(
                fontSize: 13,
                color: Color(0xFF4CAF50),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(height: 4),
          const Center(
            child: Text(
              '8 sessions • 60 min each',
              style: TextStyle(fontSize: 12, color: Color(0xFF888888)),
            ),
          ),
          const SizedBox(height: 20),
          _buildFeature('Eight 60-minute sessions'),
          _buildFeature('Personalized healing protocol'),
          _buildFeature('Flexible scheduling'),
          _buildFeature('Unlimited email support'),
          _buildFeature('Two bonus 30-min check-ins'),
          _buildFeature('Crystal healing included'),
          const SizedBox(height: 24),
          _buildGradientButton('Choose Transformation', () {}),
        ],
      ),
    );
  }

  Widget _buildSingleSessionCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.07),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Center(
            child: Text(
              'Single Session',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: Color(0xFF1A1A1A),
              ),
            ),
          ),
          const SizedBox(height: 4),
          const Center(
            child: Text(
              'Perfect for first-timers',
              style: TextStyle(fontSize: 13, color: Color(0xFF888888)),
            ),
          ),
          const SizedBox(height: 16),
          const Center(
            child: Text(
              '\$85',
              style: TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.w800,
                color: Color(0xFF1A1A1A),
              ),
            ),
          ),
          const Center(
            child: Text(
              '1 sessions • 60 min each',
              style: TextStyle(fontSize: 12, color: Color(0xFF888888)),
            ),
          ),
          const SizedBox(height: 20),
          _buildFeature('One 60-minute session'),
          _buildFeature('Pre-session consultation'),
          _buildFeature('Personalized healing approach'),
          _buildFeature('Post-session guidance'),
          const SizedBox(height: 24),
          _buildGradientButton('Choose Single Session', () {}),
        ],
      ),
    );
  }

  Widget _buildHealingJourneyCard() {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          padding: const EdgeInsets.fromLTRB(24, 32, 24, 24),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [_gradientStart, _gradientEnd],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: _gradientEnd.withOpacity(0.35),
                blurRadius: 24,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Column(
            children: [
              const Text(
                'Healing Journey',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'Most popular choice',
                style: TextStyle(fontSize: 13, color: Colors.white70),
              ),
              const SizedBox(height: 16),
              const Text(
                '\$299',
                style: TextStyle(
                  fontSize: 44,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                ),
              ),
              const Text(
                'Save 12%',
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.white70,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                '4 sessions • 60 min each',
                style: TextStyle(fontSize: 12, color: Colors.white70),
              ),
              const SizedBox(height: 20),
              _buildWhiteFeature('Four 60-minute sessions'),
              _buildWhiteFeature('Comprehensive wellness plan'),
              _buildWhiteFeature('Priority scheduling'),
              _buildWhiteFeature('Email support between sessions'),
              _buildWhiteFeature('Progress tracking'),
              const SizedBox(height: 24),
              _buildOutlineButton('Choose Healing Journey', () {}),
            ],
          ),
        ),
        Positioned(
          top: -14,
          left: 0,
          right: 0,
          child: Center(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF3E0),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: const [
                  Icon(Icons.auto_awesome, color: _primaryOrange, size: 12),
                  SizedBox(width: 4),
                  Text(
                    'Most Popular',
                    style: TextStyle(
                      color: _primaryOrange,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildFeature(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          const Icon(Icons.check, color: _primaryOrange, size: 16),
          const SizedBox(width: 10),
          Text(
            text,
            style: const TextStyle(fontSize: 13, color: Color(0xFF444444)),
          ),
        ],
      ),
    );
  }

  Widget _buildWhiteFeature(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          const Icon(Icons.check, color: Colors.white, size: 16),
          const SizedBox(width: 10),
          Text(text, style: const TextStyle(fontSize: 13, color: Colors.white)),
        ],
      ),
    );
  }

  Widget _buildGradientButton(String label, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: 48,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [_gradientStart, _gradientEnd],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
          borderRadius: BorderRadius.circular(30),
        ),
        child: Center(
          child: Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
              fontSize: 14,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildOutlineButton(String label, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: 48,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(30),
        ),
        child: Center(
          child: Text(
            label,
            style: const TextStyle(
              color: _primaryOrange,
              fontWeight: FontWeight.w600,
              fontSize: 14,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildEverySessionIncludes() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
      child: Column(
        children: [
          const Text(
            'Every Session Includes',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1A1A1A),
            ),
          ),
          const SizedBox(height: 32),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSessionFeature(
                Icons.favorite_outline,
                'Energy Assessment',
                'Thorough evaluation of your energy centers and blockages',
              ),
              _buildSessionFeature(
                Icons.wb_sunny_outlined,
                'Healing Session',
                'Hands-on or distance Reiki treatment tailored to your needs',
              ),
              _buildSessionFeature(
                Icons.eco_outlined,
                'Integration Support',
                'Guidance for maintaining balance after your session',
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSessionFeature(IconData icon, String title, String desc) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: Column(
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: const Color(0xFFFFF3E0),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(icon, color: _primaryOrange, size: 26),
            ),
            const SizedBox(height: 12),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: Color(0xFF1A1A1A),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              desc,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 11,
                color: Color(0xFF888888),
                height: 1.4,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFAQ() {
    final faqs = [
      {
        'q': 'What is Reiki healing?',
        'a':
            'Reiki is a Japanese energy healing technique that promotes relaxation, reduces stress, and supports the body\'s natural healing processes.',
      },
      {
        'q': 'Do sessions expire?',
        'a':
            'Package sessions are valid for 6 months from purchase, giving you flexibility to use them at your own pace.',
      },
      {
        'q': 'Can I switch healers?',
        'a':
            'Yes! You can book sessions with any available healer in our community.',
      },
      {
        'q': 'What if I need to reschedule?',
        'a':
            'Sessions can be rescheduled up to 24 hours before the appointment at no charge.',
      },
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          const Text(
            'Frequently Asked Questions',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1A1A1A),
            ),
          ),
          const SizedBox(height: 20),
          ...List.generate(faqs.length, (i) {
            final isOpen = _expandedFaq == i;
            return GestureDetector(
              onTap: () => setState(() => _expandedFaq = isOpen ? -1 : i),
              child: Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            faqs[i]['q']!,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF1A1A1A),
                            ),
                          ),
                        ),
                        Icon(
                          isOpen
                              ? Icons.keyboard_arrow_up
                              : Icons.keyboard_arrow_down,
                          color: const Color(0xFF888888),
                        ),
                      ],
                    ),
                    if (isOpen) ...[
                      const SizedBox(height: 10),
                      Text(
                        faqs[i]['a']!,
                        style: const TextStyle(
                          fontSize: 13,
                          color: Color(0xFF666666),
                          height: 1.5,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}
