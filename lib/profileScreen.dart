import 'package:flutter/material.dart';


class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  // ----------------------------------------------------------
  // Colors — ek jagah define, poori screen mein use
  // ----------------------------------------------------------
  static const Color primaryTeal  = Color(0xFF0F9D87);
  static const Color deepNavy     = Color(0xFF0A2342);
  static const Color lightBg      = Color(0xFFF4F7F9);
  static const Color accentGold   = Color(0xFFFFB703);
  static const Color accentCoral  = Color(0xFFE76F51);
  static const Color mutedText    = Color(0xFF8A9BB0);

  @override
  Widget build(BuildContext context) {

    // --------------------------------------------------------
    // Scaffold — poore screen ka dhancha
    // Body mein Stack use kiya hai:
    //   Layer 1: Teal header background
    //   Layer 2: Scrollable content upar
    // --------------------------------------------------------
    return Scaffold(
      backgroundColor: lightBg,

      body: Stack(
        children: [

          // --- Layer 1: Teal header background ---
          Container(
            width: double.infinity,
            height: 230,
            color: primaryTeal,
          ),

          // --- Layer 2: Poora scrollable content ---
          SafeArea(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                // Column = sab kuch upar se neeche
                children: [

                  // ==========================================
                  // APPBAR ROW — manual banana pada
                  // Row = back button | title | edit button
                  // ==========================================
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
                    child: Row(
                      children: [

                        GestureDetector(
                          onTap: () => Navigator.pop(context),
                          child: Container(
                            width: 36,
                            height: 36,
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.2),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.arrow_back_ios_new_rounded,
                              color: Colors.white,
                              size: 16,
                            ),
                          ),
                        ),

                        // Spacer = Row mein beech mein gap push karta
                        const Spacer(),

                        const Text(
                          'My Profile',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                          ),
                        ),

                        const Spacer(),

                        // Edit button — right side
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Row(

                            children: [
                              Text(
                                'Edit',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              SizedBox(width: 4),
                              Icon(
                                Icons.edit_outlined, // Pencil icon
                                color: Colors.white,
                                size: 14,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 18),

                  // ==========================================
                  // AVATAR SECTION — Stack
                  // Stack = profile image + green badge overlap
                  // ==========================================
                  Stack(
                    alignment: Alignment.center,
                    children: [

                      // Profile image container
                      // LOCAL IMAGE use karne ka tarika:
                      //
                      // Step 1: apni photo project mein daalo
                      //         path: assets/images/profile.jpg
                      //
                      // Step 2: pubspec.yaml mein likho:
                      //   flutter:
                      //     assets:
                      //       - assets/images/profile.jpg
                      //
                      // Step 3: yeh Container ka decoration update karo:
                      //   decoration: BoxDecoration(
                      //     shape: BoxShape.circle,
                      //     border: Border.all(color: Colors.white, width: 3.5),
                      //     image: DecorationImage(
                      //       image: AssetImage('assets/images/profile.jpg'),
                      //       fit: BoxFit.cover,
                      //     ),
                      //   ),
                      //   child: null,  // child hata do
                      //
                      // Abhi placeholder (jab image nahi ho):
                      Container(
                        width: 90,
                        height: 90,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: const Color(0xFF0A7B6A),
                          border: Border.all(
                            color: Colors.white,
                            width: 3.5,
                          ),
                        ),
                        // Jab tak local image na ho — initials dikhao
                        child: const Center(
                          child: Text(
                            'S',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 34,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                      ),

                      // Green verified badge — Stack se overlap hota
                      Positioned(
                        bottom: 2,
                        right: 2,
                        child: Container(
                          width: 24,
                          height: 24,
                          decoration: BoxDecoration(
                            color: const Color(0xFF2ECC71), // Green
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: Colors.white,
                              width: 2,
                            ),
                          ),
                          child: const Icon(
                            Icons.check,    // Check mark icon
                            color: Colors.white,
                            size: 13,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  // Name aur university — Column ke andar Text
                  const Text(
                    'Sara Ahsan',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'GCUF — Software Engineering',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),

                  const SizedBox(height: 22),

                  // ==========================================
                  // WHITE CONTENT AREA — Cards mein sara data
                  // Container with rounded top corners
                  // ==========================================
                  Container(
                    width: double.infinity,
                    decoration: const BoxDecoration(
                      color: lightBg,
                      borderRadius: BorderRadius.only(
                        topLeft:  Radius.circular(30),
                        topRight: Radius.circular(30),
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(16, 24, 16, 30),
                      child: Column(
                        // Column = mini stats | info card | skills | logout
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                          // ======================================
                          // MINI STATS ROW
                          // Row = 3 small stat boxes side by side
                          // ======================================
                          Row(
                            children: [
                              _buildMiniStat(
                                icon: Icons.menu_book_rounded,
                                value: '6',
                                label: 'Courses',
                                bg: const Color(0xFFE8F8F5),
                                color: primaryTeal,
                              ),
                              const SizedBox(width: 10),
                              _buildMiniStat(
                                icon: Icons.emoji_events_outlined,
                                value: '3',
                                label: 'Badges',
                                bg: const Color(0xFFFFF4E0),
                                color: accentGold,
                              ),
                              const SizedBox(width: 10),
                              _buildMiniStat(
                                icon: Icons.local_fire_department_outlined,
                                value: '12',
                                label: 'Streak',
                                bg: const Color(0xFFFFF0EE),
                                color: accentCoral,
                              ),
                            ],
                          ),

                          const SizedBox(height: 20),

                          // ======================================
                          // PERSONAL INFO CARD
                          // Card ke andar Column of Rows
                          // ======================================
                          _buildInfoCard(
                            title: 'Personal Info',
                            titleColor: primaryTeal,
                            headerBg: const Color(0xFFE8F8F5),
                            rows: [
                              _buildInfoRow(
                                icon: Icons.email_outlined,
                                iconBg:    const Color(0xFFE8F8F5),
                                iconColor: primaryTeal,
                                label: 'Email',
                                value: 'sara.ahsan@gcuf.edu',
                              ),
                              _buildInfoRow(
                                icon: Icons.location_on_outlined,
                                iconBg:    const Color(0xFFEAF3FF),
                                iconColor: deepNavy,
                                label: 'City',
                                value: 'Faisalabad, Pakistan',
                              ),
                              _buildInfoRow(
                                icon: Icons.school_outlined,
                                iconBg:    const Color(0xFFFFF4E0),
                                iconColor: accentGold,
                                label: 'Program',
                                value: 'BS Software Engineering',
                              ),
                              _buildInfoRow(
                                icon: Icons.badge_outlined,
                                iconBg:    const Color(0xFFFFF0EE),
                                iconColor: accentCoral,
                                label: 'Semester',
                                value: '5th Semester',
                                showDivider: false,  // Last row mein line mat lagao
                              ),
                            ],
                          ),

                          const SizedBox(height: 16),

                          // ======================================
                          // SKILLS CARD
                          // Wrap widget = chips automatically
                          // next line pe chale jaate hain
                          // ======================================
                          _buildSkillsCard(),

                          const SizedBox(height: 16),

                          // ======================================
                          // LOGOUT BUTTON
                          // Row = icon + text center mein
                          // ======================================
                          _buildLogoutButton(context),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================================
  // _buildMiniStat()
  // Expanded + Container + Column
  // Icon upar, value middle, label neeche
  // ==========================================================
  Widget _buildMiniStat({
    required IconData icon,
    required String value,
    required String label,
    required Color bg,
    required Color color,
  }) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Colors.black.withOpacity(0.05)),
        ),
        child: Column(
          // Column = icon upar, value middle, label neeche
          children: [
            Icon(icon, color: color, size: 22),  // Flutter Icon widget
            const SizedBox(height: 4),
            Text(
              value,
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w900,
                color: color,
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
  // _buildInfoCard()
  // Card widget ke andar:
  //   - Colored header (Row: dot + title)
  //   - List of info rows (Column)
  // ==========================================================
  Widget _buildInfoCard({
    required String title,
    required Color titleColor,
    required Color headerBg,
    required List<Widget> rows,
  }) {
    return Card(
      color: Colors.white,
      elevation: 2,
      shadowColor: Colors.black12,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        // Column = header phir rows
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          // Card header — Row: colored dot + title text
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(14, 10, 14, 10),
            decoration: BoxDecoration(
              color: headerBg,
              borderRadius: const BorderRadius.only(
                topLeft:  Radius.circular(18),
                topRight: Radius.circular(18),
              ),
            ),
            child: Row(
              // Row = small dot + uppercase title
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: titleColor,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  title.toUpperCase(),
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    color: titleColor,
                    letterSpacing: 1.2,
                  ),
                ),
              ],
            ),
          ),

          // Rows — Column ke andar sab info rows
          ...rows,
        ],
      ),
    );
  }

  // ==========================================================
  // _buildInfoRow()
  // Row = icon box | Column(label + value) | chevron arrow
  // ==========================================================
  Widget _buildInfoRow({
    required IconData icon,
    required Color iconBg,
    required Color iconColor,
    required String label,
    required String value,
    bool showDivider = true,   // Last row mein false karo
  }) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(14, 10, 14, 10),
          child: Row(
            // Row = icon box | info | right arrow
            children: [

              // Icon box — Container + Icon widget
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: iconBg,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: iconColor, size: 17),
              ),

              const SizedBox(width: 12),

              // Text info — Expanded + Column
              Expanded(
                child: Column(
                  // Column = label upar, value neeche
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label,
                      style: const TextStyle(
                        fontSize: 10,
                        color: mutedText,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 1),
                    Text(
                      value,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: deepNavy,
                      ),
                    ),
                  ],
                ),
              ),

              // Right arrow — chevron icon
              const Icon(
                Icons.chevron_right_rounded,
                color: mutedText,
                size: 20,
              ),
            ],
          ),
        ),

        // Rows ke beech thin divider line
        if (showDivider)
          const Divider(
            height: 1,
            indent: 14,
            endIndent: 14,
            color: Color(0xFFF0F0F0),
          ),
      ],
    );
  }

  // ==========================================================
  // _buildSkillsCard()
  // Card ke andar:
  //   - Header Row
  //   - Wrap = chips automatically wrap ho jaate hain
  // ==========================================================
  Widget _buildSkillsCard() {
    // Skills ki list — (name, background color, text color)
    final skills = [
      ('Flutter', const Color(0xFFE8F8F5), primaryTeal),
      ('Dart',    const Color(0xFFEAF3FF), deepNavy),
      ('Python',  const Color(0xFFFFF4E0), const Color(0xFF9B6900)),
      ('Git',     const Color(0xFFFFF0EE), accentCoral),
      ('SQL',     const Color(0xFFF0EEFF), const Color(0xFF5C4DB1)),
      ('UML',     const Color(0xFFE8F8F5), primaryTeal),
    ];

    return Card(
      color: Colors.white,
      elevation: 2,
      shadowColor: Colors.black12,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Header — Row: dot + "SKILLS" title
            Row(
              children: [
                Container(
                  width: 8, height: 8,
                  decoration: const BoxDecoration(
                    color: accentCoral,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 8),
                const Text(
                  'SKILLS',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    color: accentCoral,
                    letterSpacing: 1.2,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            // Wrap = chips zyada hon to next line pe chale jaate hain
            Wrap(
              spacing: 8,    // horizontal chips ke beech gap
              runSpacing: 8, // vertical lines ke beech gap
              children: skills.map((skill) {
                return Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 12, vertical: 5),
                  decoration: BoxDecoration(
                    color: skill.$2,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    skill.$1,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: skill.$3,
                    ),
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }

  // ==========================================================
  // _buildLogoutButton()
  // GestureDetector = tap detect karta hai
  // Container + Row = icon + "Logout" text center mein
  // ==========================================================
  Widget _buildLogoutButton(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // Yahan logout logic likhna — abhi bas back jata hai
        Navigator.pop(context);
      },
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: const Color(0xFFFFF0EE),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFFFCCBB)),
        ),
        child: const Row(
          // Row = logout icon | "Logout" text — center mein
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.logout_rounded,   // Logout door icon
              color: accentCoral,
              size: 18,
            ),
            SizedBox(width: 8),
            Text(
              'Logout',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w800,
                color: accentCoral,
              ),
            ),
          ],
        ),
      ),
    );
  }
}