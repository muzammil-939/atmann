import 'package:flutter/material.dart';

import 'book_healer_dialog.dart';

// ─── Data Models ─────────────────────────────────────────────────────────────

class Healer {
  final String name;
  final String location;
  final String bio;
  final String specialty;
  final String experience;
  final double price;
  final bool isRemote;
  final int rating;
  final Color avatarColor1;
  final Color avatarColor2;
  final String? imageUrl;

  const Healer({
    required this.name,
    required this.location,
    required this.bio,
    required this.specialty,
    required this.experience,
    required this.price,
    required this.isRemote,
    required this.rating,
    required this.avatarColor1,
    required this.avatarColor2,
    this.imageUrl,
  });
}

const List<Healer> sampleHealers = [
  Healer(
    name: 'Fouzaan',
    location: '',
    bio: '',
    specialty: 'Usui Reiki',
    experience: '1+ years',
    price: 45,
    isRemote: true,
    rating: 0,
    avatarColor1: Color(0xFFFFA040),
    avatarColor2: Color(0xFFFFD080),
  ),
  Healer(
    name: 'Tanushree Dwivedi',
    location: 'Pune, Maharashtra',
    bio: '',
    specialty: 'Karuna Reiki',
    experience: '1+ years',
    price: 45,
    isRemote: true,
    rating: 0,
    avatarColor1: Color(0xFFFFA040),
    avatarColor2: Color(0xFFFFD080),
  ),
  Healer(
    name: 'Priya Sharma',
    location: 'Mumbai, Maharashtra',
    bio: 'Certified practitioner with deep expertise in energy healing.',
    specialty: 'Crystal Healing',
    experience: '3+ years',
    price: 60,
    isRemote: true,
    rating: 5,
    avatarColor1: Color(0xFF9B59B6),
    avatarColor2: Color(0xFFD7BDE2),
  ),
  Healer(
    name: 'Arjun Mehta',
    location: 'Bangalore, Karnataka',
    bio: 'Specializing in chakra alignment and sound therapy.',
    specialty: 'Sound Healing',
    experience: '2+ years',
    price: 50,
    isRemote: false,
    rating: 4,
    avatarColor1: Color(0xFF1ABC9C),
    avatarColor2: Color(0xFFA2D9CE),
  ),
  Healer(
    name: 'Meena Iyer',
    location: 'Chennai, Tamil Nadu',
    bio: 'Holistic healer focusing on Kundalini awakening.',
    specialty: 'Kundalini Reiki',
    experience: '5+ years',
    price: 75,
    isRemote: true,
    rating: 5,
    avatarColor1: Color(0xFFE74C3C),
    avatarColor2: Color(0xFFF1948A),
  ),
];

const List<String> healerCategories = [
  'All',
  'Usui Reiki',
  'Karuna Reiki',
  'Kundalini Reiki',
  'Holy Fire Reiki',
  'Crystal Healing',
  'Chakra Balancing',
  'Distance Healing',
  'Sound Healing',
];

// ─── Main Screen ──────────────────────────────────────────────────────────────

class FindYourHealerScreen extends StatefulWidget {
  const FindYourHealerScreen({super.key});

  @override
  State<FindYourHealerScreen> createState() => _FindYourHealerScreenState();
}

class _FindYourHealerScreenState extends State<FindYourHealerScreen> {
  String _selectedCategory = 'All';
  bool _remoteOnly = false;
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  List<Healer> get _filtered => sampleHealers.where((h) {
    final matchesCat =
        _selectedCategory == 'All' || h.specialty == _selectedCategory;
    final matchesRemote = !_remoteOnly || h.isRemote;
    final q = _searchQuery.toLowerCase();
    final matchesSearch =
        q.isEmpty ||
        h.name.toLowerCase().contains(q) ||
        h.specialty.toLowerCase().contains(q);
    return matchesCat && matchesRemote && matchesSearch;
  }).toList();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
        color: const Color(0xFFFAF7F2),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 8),
            const Text(
              'Find Your Healer',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1A1A2E),
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'Browse our community of certified\nReiki practitioners ready to guide your\nhealing journey',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: Color(0xFF666680),
                height: 1.5,
              ),
            ),
            const SizedBox(height: 24),

            // ── Filter Card ────────────────────────────────────────────────
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.06),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Search bar
                  Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFFF5F5F5),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: TextField(
                      controller: _searchController,
                      onChanged: (v) => setState(() => _searchQuery = v),
                      style: const TextStyle(fontSize: 14),
                      decoration: const InputDecoration(
                        hintText: 'Search healers...',
                        hintStyle: TextStyle(
                          color: Color(0xFFAAAAAA),
                          fontSize: 14,
                        ),
                        prefixIcon: Icon(
                          Icons.search,
                          color: Color(0xFFAAAAAA),
                          size: 20,
                        ),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(
                          vertical: 12,
                          horizontal: 12,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Remote Sessions button
                  GestureDetector(
                    onTap: () => setState(() => _remoteOnly = !_remoteOnly),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      decoration: BoxDecoration(
                        color: _remoteOnly
                            ? const Color(0xFF4A47E0)
                            : Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: _remoteOnly
                              ? const Color(0xFF4A47E0)
                              : const Color(0xFFDDDDDD),
                        ),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.videocam_outlined,
                            size: 18,
                            color: _remoteOnly
                                ? Colors.white
                                : const Color(0xFF333333),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'Remote Sessions',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: _remoteOnly
                                  ? Colors.white
                                  : const Color(0xFF333333),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),

                  // Category chips
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: healerCategories.map((cat) {
                      final isSelected = cat == _selectedCategory;
                      return GestureDetector(
                        onTap: () => setState(() => _selectedCategory = cat),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? const Color(0xFFF97316)
                                : const Color(0xFFF0F0F0),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            cat,
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: isSelected
                                  ? FontWeight.w600
                                  : FontWeight.w400,
                              color: isSelected
                                  ? Colors.white
                                  : const Color(0xFF444444),
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // ── Healer Cards ───────────────────────────────────────────────
            ..._filtered.map(
              (h) => Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: _HealerCard(healer: h),
              ),
            ),

            if (_filtered.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 40),
                child: Text(
                  'No healers found.\nTry a different filter.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey.shade500, fontSize: 14),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

// ─── Healer Card ─────────────────────────────────────────────────────────────

class _HealerCard extends StatelessWidget {
  final Healer healer;
  const _HealerCard({required this.healer});

  Color get _badgeColor {
    switch (healer.specialty) {
      case 'Usui Reiki':
        return const Color(0xFFF97316);
      case 'Karuna Reiki':
        return const Color(0xFFEF4444);
      case 'Kundalini Reiki':
        return const Color(0xFF8B5CF6);
      case 'Crystal Healing':
        return const Color(0xFF06B6D4);
      case 'Sound Healing':
        return const Color(0xFF10B981);
      default:
        return const Color(0xFF6366F1);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Gradient header with avatar
          Container(
            height: 110,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  healer.avatarColor2.withOpacity(0.35),
                  const Color(0xFFE8E4FF).withOpacity(0.5),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            padding: const EdgeInsets.only(left: 16, top: 20),
            alignment: Alignment.centerLeft,
            child: Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                gradient: LinearGradient(
                  colors: [healer.avatarColor1, healer.avatarColor2],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: healer.imageUrl != null
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular(14),
                      child: Image.network(healer.imageUrl!, fit: BoxFit.cover),
                    )
                  : const Center(
                      child: Text(
                        '✦',
                        style: TextStyle(fontSize: 28, color: Colors.white),
                      ),
                    ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Name + rating
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Text(
                        healer.name,
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1A1A2E),
                        ),
                      ),
                    ),
                    const Icon(Icons.star, color: Color(0xFFFFC107), size: 15),
                    const SizedBox(width: 2),
                    Text(
                      '${healer.rating}',
                      style: const TextStyle(
                        fontSize: 13,
                        color: Color(0xFF888888),
                      ),
                    ),
                  ],
                ),

                // Location
                if (healer.location.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on_outlined,
                        size: 13,
                        color: Color(0xFF888888),
                      ),
                      const SizedBox(width: 3),
                      Text(
                        healer.location,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Color(0xFF888888),
                        ),
                      ),
                    ],
                  ),
                ],

                // Bio
                if (healer.bio.isNotEmpty) ...[
                  const SizedBox(height: 6),
                  Text(
                    healer.bio,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Color(0xFF666666),
                      height: 1.4,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],

                const SizedBox(height: 10),

                // Specialty badge
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: _badgeColor.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    healer.specialty,
                    style: TextStyle(
                      fontSize: 12,
                      color: _badgeColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),

                const SizedBox(height: 10),

                // Experience + remote
                Row(
                  children: [
                    const Icon(
                      Icons.access_time,
                      size: 14,
                      color: Color(0xFF888888),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      healer.experience,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Color(0xFF888888),
                      ),
                    ),
                    if (healer.isRemote) ...[
                      const SizedBox(width: 16),
                      const Icon(
                        Icons.videocam_outlined,
                        size: 14,
                        color: Color(0xFF888888),
                      ),
                      const SizedBox(width: 4),
                      const Text(
                        'Remote',
                        style: TextStyle(
                          fontSize: 12,
                          color: Color(0xFF888888),
                        ),
                      ),
                    ],
                  ],
                ),

                const SizedBox(height: 14),

                // Price + actions
                Row(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'From',
                          style: TextStyle(
                            fontSize: 11,
                            color: Color(0xFF888888),
                          ),
                        ),
                        Text(
                          '\$${healer.price.toInt()}',
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1A1A2E),
                          ),
                        ),
                      ],
                    ),
                    const Spacer(),
                    GestureDetector(
                      onTap: () {
                        Navigator.of(context).pushNamed('/view_profile');
                      },
                      child: const Row(
                        children: [
                          Icon(
                            Icons.remove_red_eye_outlined,
                            size: 16,
                            color: Color(0xFF444444),
                          ),
                          SizedBox(width: 5),
                          Text(
                            'View Profile',
                            style: TextStyle(
                              fontSize: 13,
                              color: Color(0xFF444444),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    ElevatedButton.icon(
                      onPressed: () => showBookingDialog(context),
                      icon: const Icon(Icons.calendar_today_outlined, size: 14),
                      label: const Text('Book'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFF97316),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 10,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        textStyle: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                        elevation: 0,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void showBookingDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const BookingDialog(),
    );
  }
}
