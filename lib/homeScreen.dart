import 'package:flutter/material.dart';
import 'profileScreen.dart';


class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  // ----------------------------------------------------------
  // App ke colors — ek jagah define kiye
  // ----------------------------------------------------------
  static const Color primaryTeal  = Color(0xFF0F9D87); // Main teal
  static const Color deepNavy     = Color(0xFF0A2342); // Dark navy
  static const Color lightBg      = Color(0xFFF4F7F9); // Background
  static const Color accentGold   = Color(0xFFFFB703); // Golden
  static const Color accentCoral  = Color(0xFFE76F51); // Coral/orange
  static const Color mutedText    = Color(0xFF8A9BB0); // Grey text

  @override
  Widget build(BuildContext context) {


    return Scaffold(
      backgroundColor: lightBg,

      // ------------------------------------------------------
      // AppBar — upar wala teal bar
      // Left: app title | Right: notification bell icon
      // ------------------------------------------------------
      appBar: AppBar(
        backgroundColor: primaryTeal,
        elevation: 0,

        // Title — left side
        title: const Text(
          'PathFinder',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w800,
            letterSpacing: 0.5,
          ),
        ),

        // Bell icon — right side mein actions list mein jaata hai
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 14),
            child: Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                shape: BoxShape.circle,
              ),

              child: const Icon(
                Icons.notifications_outlined, // Bell icon
                color: Colors.white,
                size: 20,
              ),
            ),
          ),
        ],
      ),

      // ------------------------------------------------------
      // Body — screen ka main content
      // SingleChildScrollView = scroll enable karta hai
      // Iske andar ek Column hai jisme sab kuch upar se neeche
      // ------------------------------------------------------
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // ================================================
            //  WELCOME BANNER
            // Stack widget = layers ek ke upar ek
            // ================================================
            _buildWelcomeBanner(),

            // SizedBox = sirf gap / space dene ke liye
            const SizedBox(height: 20),

            // ================================================
            // STATS ROW
            // Row widget = 3 cards side by side
            // ================================================
            _buildStatsRow(),

            const SizedBox(height: 22),

            // ================================================
            //  MY COURSES SECTION
            // Column ke andar multiple Cards
            // ================================================
            _buildSectionTitle('My Courses'),
            const SizedBox(height: 10),

            // Har course card alag call se banta hai
            _buildCourseCard(
              icon: Icons.phone_android_outlined,   // Mobile icon
              name: 'Flutter Dev',
              sub: 'Widgets & State Mgmt',
              percent: 0.72,
              color: primaryTeal,
            ),
            _buildCourseCard(
              icon: Icons.settings_outlined,        // Gear/compiler icon
              name: 'Compiler Design',
              sub: 'Lexical Analysis & FA',
              percent: 0.88,
              color: const Color(0xFF2EC4B6),
            ),
            _buildCourseCard(
              icon: Icons.lock_outline,             // Lock/security icon
              name: 'Cybersecurity',
              sub: 'CIA Triad & Attacks',
              percent: 0.55,
              color: accentCoral,
            ),
            _buildCourseCard(
              icon: Icons.code_outlined,            // Code icon
              name: 'Web Dev Tools',
              sub: 'JIRA, Git, Postman',
              percent: 0.65,
              color: accentGold,
            ),

            const SizedBox(height: 24),
          ],
        ),
      ),

      // ------------------------------------------------------
      // BottomNavigationBar — neeche ke 4 tabs
      // Yeh Row ki tarah kaam karta hai — sab side by side
      // ------------------------------------------------------
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,                     // 0 = Home tab selected
        selectedItemColor:   primaryTeal,
        unselectedItemColor: mutedText,
        showUnselectedLabels: true,
        backgroundColor: Colors.white,
        type: BottomNavigationBarType.fixed,
        elevation: 10,
        items: const [
          // Tab 1: Home
          BottomNavigationBarItem(
            icon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          // Tab 2: Search
          BottomNavigationBarItem(
            icon: Icon(Icons.search_rounded),
            label: 'Search',
          ),
          // Tab 3: Courses
          BottomNavigationBarItem(
            icon: Icon(Icons.menu_book_rounded),
            label: 'Courses',
          ),
          // Tab 4: Profile
          BottomNavigationBarItem(
            icon: Icon(Icons.person_rounded),
            label: 'Profile',
          ),
        ],

        // Tab click hone par kya ho
        onTap: (index) {
          // Index 3 = Profile tab — ProfileScreen pe jaao
          if (index == 3) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const ProfileScreen(),
              ),
            );
          }
        },
      ),
    );
  }

  // ==========================================================
  // _buildWelcomeBanner()
  // Stack widget — teen layers
  // ==========================================================
  Widget _buildWelcomeBanner() {
    return Stack(
      children: [

        // --- Layer 1: Teal background ---
        Container(
          width: double.infinity,
          height: 170,
          margin: const EdgeInsets.fromLTRB(16, 16, 16, 0),
          decoration: BoxDecoration(
            color: primaryTeal,
            borderRadius: BorderRadius.circular(22),
          ),
        ),

        // --- Layer 2a: Badi decorative circle (top-right) ---
        Positioned(
          top: 16,
          right: 16,
          child: Container(
            width: 110,
            height: 110,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.10),
              shape: BoxShape.circle,
            ),
          ),
        ),

        // --- Layer 2b: Choti decorative circle ---
        Positioned(
          top: 80,
          right: -5,
          child: Container(
            width: 65,
            height: 65,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.07),
              shape: BoxShape.circle,
            ),
          ),
        ),

        // --- Layer 3: Content — Avatar + Text + Badge ---
        Positioned(
          top: 16,
          left: 16,
          right: 16,
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.25),
                    shape: BoxShape.circle,
                  ),
                  child: const Center(
                    child: Text(
                      'S',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 14),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Good Morning,',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 2),
                    const Text(
                      'Sara Ahsan',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 4),
                      decoration: BoxDecoration(
                        color: accentCoral,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        'Student',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),

        // --- Layer 4: Motivational quote — neeche ---
        const Positioned(
          bottom: 14,
          left: 28,
          child: Text(
            '"Keep learning, keep growing!"',
            style: TextStyle(
              color: Colors.white60,
              fontSize: 11,
              fontStyle: FontStyle.italic,
            ),
          ),
        ),

      ],
    );
  }

  // ==========================================================
  // _buildStatsRow()
  // Row widget = 3 stat cards horizontally side by side
  // Expanded = har card equal space leta hai
  // ==========================================================
  Widget _buildStatsRow() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [

          // Card 1: Courses
          Expanded(
            child: _buildStatCard(
              icon: Icons.menu_book_rounded,         // Book icon
              iconColor: primaryTeal,
              value: '6',
              label: 'Courses',
              bgColor: const Color(0xFFE8F8F5),
              valueColor: primaryTeal,
            ),
          ),
          const SizedBox(width: 10),

          // Card 2: Done %
          Expanded(
            child: _buildStatCard(
              icon: Icons.check_circle_outline,      // Check icon
              iconColor: deepNavy,
              value: '74%',
              label: 'Done',
              bgColor: const Color(0xFFEAF3FF),
              valueColor: deepNavy,
            ),
          ),
          const SizedBox(width: 10),

          // Card 3: Badges
          Expanded(
            child: _buildStatCard(
              icon: Icons.emoji_events_outlined,     // Trophy icon
              iconColor: accentGold,
              value: '3',
              label: 'Badges',
              bgColor: const Color(0xFFFFF4E0),
              valueColor: accentGold,
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================================
  // _buildStatCard()
  // Card widget = ek bordered elevated box
  // Column = icon upar, value middle, label neeche
  // ==========================================================
  Widget _buildStatCard({
    required IconData icon,
    required Color iconColor,
    required String value,
    required String label,
    required Color bgColor,
    required Color valueColor,
  }) {
    return Card(
      color: bgColor,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: iconColor, size: 24),
            const SizedBox(height: 6),
            Text(
              value,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w900,
                color: valueColor,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: const TextStyle(
                fontSize: 10,
                color: mutedText,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ==========================================================
  // _buildSectionTitle()
  // Simple Padding + Text widget
  // ==========================================================
  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 17,
          fontWeight: FontWeight.w800,
          color: deepNavy,
        ),
      ),
    );
  }

  // ==========================================================
  // _buildCourseCard()
  // Card widget = har course ka ek box
  // Row = icon box | info column | percentage text
  // Column = course name aur subtitle upar neeche
  // LinearProgressIndicator = progress bar
  // ==========================================================
  Widget _buildCourseCard({
    required IconData icon,
    required String name,
    required String sub,
    required double percent,
    required Color color,
  }) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
      child: Card(
        color: Colors.white,
        elevation: 2,
        shadowColor: Colors.black12,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [

              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: color.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  icon,
                  color: color,
                  size: 22,
                ),
              ),

              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w800,
                        color: deepNavy,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      sub,
                      style: const TextStyle(
                        fontSize: 11,
                        color: mutedText,
                      ),
                    ),
                    const SizedBox(height: 8),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(6),
                      child: LinearProgressIndicator(
                        value: percent,
                        backgroundColor: color.withOpacity(0.15),
                        color: color,
                        minHeight: 5,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 10),

              Text(
                '${(percent * 100).toInt()}%',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w800,
                  color: color,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}