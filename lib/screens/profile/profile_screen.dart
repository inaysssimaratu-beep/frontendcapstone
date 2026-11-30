
import 'package:flutter/material.dart';
import 'edit_profile_screen.dart';
import 'settings_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  static const Color textColor = Color(0xFF202B45);
  static const Color mutedColor = Color(0xFF64748B);
  static const Color blue = Color(0xFF0593C6);

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {

  // DATA PROFILE
  String name = 'Bulan Bintang Rembulan';
  String username = '@bulan.learns';
  String email = 'bulan@example.com';
  String bio = 'Belajar Inggris biar bisa kuliah di luar negeri.';

  // EDIT PROFILE
  Future<void> _openEditProfile() async {
    final result = await Navigator.push<Map<String, String>>(
      context,
      MaterialPageRoute(
        builder: (_) => EditProfileScreen(
          name: name,
          username: username,
          email: email,
          bio: bio,
        ),
      ),
    );

    if (!mounted || result == null) return;

    setState(() {
      name = result['name'] ?? name;
      username = result['username'] ?? username;
      email = result['email'] ?? email;
      bio = result['bio'] ?? bio;
    });
  }

  // OPEN SETTINGS
  void _openSettings() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const SettingsScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFF6F8FC),
              Color(0xFF252B38),
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(18, 8, 18, 24),
            child: Column(
              children: [

                // HEADER
                Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(
                        Icons.arrow_back_ios_new_rounded,
                        size: 19,
                        color: ProfileScreen.mutedColor,
                      ),
                    ),

                    const Spacer(),

                    const Column(
                      children: [
                        Text(
                          'My Profile',
                          style: TextStyle(
                            color: ProfileScreen.textColor,
                            fontSize: 20,
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          'Manage your account and settings',
                          style: TextStyle(
                            color: ProfileScreen.mutedColor,
                            fontSize: 10,
                            fontFamily: 'Poppins',
                          ),
                        ),
                      ],
                    ),

                    const Spacer(),
                    const SizedBox(width: 48),
                  ],
                ),

                const SizedBox(height: 18),

                // PROFILE CARD
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.10),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      _buildAvatar(),

                      const SizedBox(width: 16),

                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              name,
                              style: const TextStyle(
                                color: ProfileScreen.textColor,
                                fontSize: 15,
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.w700,
                              ),
                            ),

                            const SizedBox(height: 3),

                            Text(
                              email,
                              style: const TextStyle(
                                color: ProfileScreen.mutedColor,
                                fontSize: 11,
                                fontFamily: 'Poppins',
                              ),
                            ),

                            const SizedBox(height: 10),

                            GestureDetector(
                              onTap: _openEditProfile,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 13,
                                  vertical: 7,
                                ),
                                decoration: BoxDecoration(
                                  color: ProfileScreen.blue,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: const Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Icons.edit_rounded,
                                      color: Colors.white,
                                      size: 12,
                                    ),
                                    SizedBox(width: 5),
                                    Text(
                                      'Edit Profile',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 11,
                                        fontFamily: 'Poppins',
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 14),

                // LEVEL PROGRESS
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.10),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    children: [
                      const Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Menuju Level 3',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 11,
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Text(
                            '340 / 500 XP',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 11,
                              fontFamily: 'Poppins',
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 8),

                      ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: const LinearProgressIndicator(
                          value: 340 / 500,
                          minHeight: 6,
                          backgroundColor: Color(0xFFD9D9D9),
                          valueColor: AlwaysStoppedAnimation<Color>(
                            ProfileScreen.blue,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 14),

                // STATISTICS
                Row(
                  children: [
                    Expanded(
                      child: _buildStatCard(
                        icon: Icons.menu_book_rounded,
                        iconColor: const Color(0xFF6879F5),
                        backgroundColor: const Color(0x33EAE7FF),
                        value: '15',
                        label: 'Lessons\nCompleted',
                      ),
                    ),

                    const SizedBox(width: 10),

                    Expanded(
                      child: _buildStatCard(
                        icon: Icons.local_fire_department_rounded,
                        iconColor: const Color(0xFFFFA34D),
                        backgroundColor: const Color(0x33DFF5EA),
                        value: '7',
                        label: 'Day Streak',
                      ),
                    ),

                    const SizedBox(width: 10),

                    Expanded(
                      child: _buildStatCard(
                        icon: Icons.stars_rounded,
                        iconColor: const Color(0xFFFFC43D),
                        backgroundColor: const Color(0x33EAE7FF),
                        value: '120',
                        label: 'Words Learned',
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                // SETTINGS
                _buildMenuItem(
                  icon: Icons.settings_rounded,
                  iconBackground: const Color(0xFFEAE7FF),
                  title: 'Settings',
                  subtitle: 'Sound, notifications, app preferences',
                  onTap: _openSettings,
                ),

                const SizedBox(height: 10),

                // NOTIFICATIONS
                _buildMenuItem(
                  icon: Icons.notifications_active_rounded,
                  iconBackground: const Color(0xFFDFF5EA),
                  title: 'Notifications',
                  subtitle: 'Alerts, reminders, push settings',
                  onTap: () {},
                ),

                const SizedBox(height: 10),

                // HELP & SUPPORT
                _buildMenuItem(
                  icon: Icons.headset_mic_rounded,
                  iconBackground: const Color(0xFFDFF5EA),
                  title: 'Help & Support',
                  subtitle: 'FAQs, contact us, feedback',
                  onTap: () {},
                ),

                const SizedBox(height: 10),

                // USER FEEDBACK
                _buildMenuItem(
                  icon: Icons.rate_review_rounded,
                  iconBackground: const Color(0xFFEAE7FF),
                  title: 'User Feedback',
                  subtitle: 'Share your thoughts and suggestions',
                  onTap: () {},
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // AVATAR
  Widget _buildAvatar() {
    return Container(
      width: 108,
      height: 125,
      decoration: BoxDecoration(
        color: const Color(0xFFEAE7FF),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(top: 36, left: 36, child: _avatarEye()),
          Positioned(top: 36, right: 36, child: _avatarEye()),
          Positioned(top: 46, left: 30, child: _avatarCheek()),
          Positioned(top: 46, right: 30, child: _avatarCheek()),
        ],
      ),
    );
  }

  Widget _avatarEye() {
    return Container(
      width: 7,
      height: 8,
      decoration: const BoxDecoration(
        color: Color(0xFF3D2B1F),
        shape: BoxShape.circle,
      ),
    );
  }

  Widget _avatarCheek() {
    return Container(
      width: 10,
      height: 6,
      decoration: BoxDecoration(
        color: const Color(0xFFF4A0A0).withValues(alpha: 0.60),
        shape: BoxShape.circle,
      ),
    );
  }

  // STAT CARD
  Widget _buildStatCard({
    required IconData icon,
    required Color iconColor,
    required Color backgroundColor,
    required String value,
    required String label,
  }) {
    return Container(
      height: 125,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              color: iconColor,
              size: 21,
            ),
          ),

          const SizedBox(height: 5),

          Text(
            value,
            style: const TextStyle(
              color: ProfileScreen.textColor,
              fontSize: 20,
              fontFamily: 'Inter',
              fontWeight: FontWeight.w700,
            ),
          ),

          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: ProfileScreen.mutedColor,
              fontSize: 9,
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  // MENU ITEM
  Widget _buildMenuItem({
    required IconData icon,
    required Color iconBackground,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: 62,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.10),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                color: iconBackground,
                borderRadius: BorderRadius.circular(9),
              ),
              child: Icon(
                icon,
                color: ProfileScreen.mutedColor,
                size: 20,
              ),
            ),

            const SizedBox(width: 12),

            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: ProfileScreen.textColor,
                      fontSize: 13,
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  Text(
                    subtitle,
                    style: const TextStyle(
                      color: ProfileScreen.mutedColor,
                      fontSize: 9,
                      fontFamily: 'Poppins',
                    ),
                  ),
                ],
              ),
            ),

            const Icon(
              Icons.chevron_right_rounded,
              color: ProfileScreen.mutedColor,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }
}
