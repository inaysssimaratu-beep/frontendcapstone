
import 'dart:ui';
import 'package:flutter/material.dart';
import '../../core/theme/app_theme_controller.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  static const Color blueColor = Color(0xFF5268D9);

  @override
  Widget build(BuildContext context) {
    final controller = AppThemeController.instance;

    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        final isLight = controller.themeMode == ThemeMode.light;

        final textColor = isLight
            ? const Color(0xFF202B45)
            : const Color(0xFFF6F8FC);

        final mutedColor = isLight
            ? const Color(0xFF64748B)
            : const Color(0xFFB0BAC9);

        // GLASS COLORS
        final glassColor = isLight
            ? Colors.white.withValues(alpha: 0.52)
            : const Color(0xFFB8C1CD).withValues(alpha: 0.12);

        final glassBorder = isLight
            ? Colors.white.withValues(alpha: 0.85)
            : Colors.white.withValues(alpha: 0.16);

        // BACKGROUND MATCHING PROFILE SCREEN
        final backgroundColors = isLight
            ? const [
                Color(0xFFF6F8FC),
                Color(0xFFE6F0F7),
              ]
            : const [
                Color(0xFFF6F8FC),
                Color(0xFF252B38),
              ];

        return Scaffold(
          backgroundColor: isLight
              ? const Color(0xFFE6F0F7)
              : const Color(0xFF252B38),

          body: Container(
            width: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: backgroundColors,
              ),
            ),

            child: SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(
                  20, 12, 20, 30,
                ),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    // HEADER
                    Row(
                      children: [
                        IconButton(
                          onPressed: () => Navigator.pop(context),
                          icon: Icon(
                            Icons.arrow_back_ios_new_rounded,
                            color: textColor,
                          ),
                        ),

                        const SizedBox(width: 8),

                        Text(
                          'Settings',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: textColor,
                            fontFamily: 'Poppins',
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 42),

                    // APPEARANCE
                    Text(
                      'Appearance',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: textColor,
                        fontFamily: 'Poppins',
                      ),
                    ),

                    const SizedBox(height: 8),

                    Text(
                      'Customize how NOLA looks on your device',
                      style: TextStyle(
                        fontSize: 13,
                        color: mutedColor,
                        fontFamily: 'Poppins',
                      ),
                    ),

                    const SizedBox(height: 28),

                    // GLASS THEME PANEL
                    _glassPanel(
                      glassColor: glassColor,
                      glassBorder: glassBorder,

                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                          Row(
                            children: [
                              const Icon(
                                Icons.palette_rounded,
                                color: blueColor,
                                size: 25,
                              ),

                              const SizedBox(width: 12),

                              Text(
                                'Choose Theme',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: textColor,
                                  fontFamily: 'Poppins',
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 12),

                          Text(
                            'Select your preferred appearance',
                            style: TextStyle(
                              fontSize: 12,
                              color: mutedColor,
                              fontFamily: 'Poppins',
                            ),
                          ),

                          const SizedBox(height: 22),

                          // LIGHT MODE
                          _buildThemeButton(
                            controller: controller,
                            mode: ThemeMode.light,
                            icon: Icons.light_mode_rounded,
                            title: 'Light Mode',
                            subtitle: 'Bright and clean appearance',
                            isSelected: isLight,
                            isLight: isLight,
                            textColor: textColor,
                            mutedColor: mutedColor,
                            glassBorder: glassBorder,
                          ),

                          const SizedBox(height: 12),

                          // DARK MODE
                          _buildThemeButton(
                            controller: controller,
                            mode: ThemeMode.dark,
                            icon: Icons.dark_mode_rounded,
                            title: 'Dark Mode',
                            subtitle: 'Comfortable in low light',
                            isSelected: !isLight,
                            isLight: isLight,
                            textColor: textColor,
                            mutedColor: mutedColor,
                            glassBorder: glassBorder,
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    // INFORMATION GLASS PANEL
                    _glassPanel(
                      glassColor: glassColor,
                      glassBorder: glassBorder,
                      padding: const EdgeInsets.all(18),

                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(
                            Icons.info_outline_rounded,
                            color: blueColor,
                            size: 25,
                          ),

                          const SizedBox(width: 13),

                          Expanded(
                            child: Text(
                              'Your selected theme will be applied '
                              'throughout the NOLA application.',
                              style: TextStyle(
                                fontSize: 12,
                                color: mutedColor,
                                height: 1.6,
                                fontFamily: 'Poppins',
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 30),

                    // CURRENT THEME
                    Center(
                      child: Text(
                        'Currently using '
                        '${isLight ? 'Light Mode' : 'Dark Mode'}',
                        style: TextStyle(
                          fontSize: 11,
                          color: mutedColor,
                          fontFamily: 'Poppins',
                        ),
                      ),
                    ),

                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  // GLASS CONTAINER
  static Widget _glassPanel({
    required Widget child,
    required Color glassColor,
    required Color glassBorder,
    EdgeInsetsGeometry padding = const EdgeInsets.all(18),
  }) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(22),

      child: BackdropFilter(
        filter: ImageFilter.blur(
          sigmaX: 14,
          sigmaY: 14,
        ),

        child: Container(
          width: double.infinity,
          padding: padding,

          decoration: BoxDecoration(
            color: glassColor,
            borderRadius: BorderRadius.circular(22),

            border: Border.all(
              color: glassBorder,
              width: 0.8,
            ),
          ),

          child: child,
        ),
      ),
    );
  }

  // THEME BUTTON
  static Widget _buildThemeButton({
    required AppThemeController controller,
    required ThemeMode mode,
    required IconData icon,
    required String title,
    required String subtitle,
    required bool isSelected,
    required bool isLight,
    required Color textColor,
    required Color mutedColor,
    required Color glassBorder,
  }) {
    final tileColor = isSelected
        ? blueColor.withValues(
            alpha: isLight ? 0.11 : 0.25,
          )
        : Colors.white.withValues(
            alpha: isLight ? 0.42 : 0.055,
          );

    final tileBorder = isSelected
        ? blueColor
        : glassBorder;

    final iconBackground = blueColor.withValues(
      alpha: isLight ? 0.12 : 0.20,
    );

    return Material(
      color: Colors.transparent,

      child: InkWell(
        borderRadius: BorderRadius.circular(16),

        onTap: () async {
          await controller.setThemeMode(mode);
        },

        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),

          width: double.infinity,
          padding: const EdgeInsets.all(15),

          decoration: BoxDecoration(
            color: tileColor,
            borderRadius: BorderRadius.circular(16),

            border: Border.all(
              color: tileBorder,
              width: isSelected ? 1.5 : 0.8,
            ),
          ),

          child: Row(
            children: [

              // ICON
              Container(
                width: 45,
                height: 45,

                decoration: BoxDecoration(
                  color: iconBackground,
                  borderRadius: BorderRadius.circular(13),
                ),

                child: Icon(
                  icon,
                  color: blueColor,
                  size: 23,
                ),
              ),

              const SizedBox(width: 13),

              // TEXT
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: textColor,
                        fontFamily: 'Poppins',
                      ),
                    ),

                    const SizedBox(height: 4),

                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 11,
                        color: mutedColor,
                        fontFamily: 'Poppins',
                      ),
                    ),

                  ],
                ),
              ),

              // SELECTED INDICATOR
              Icon(
                isSelected
                    ? Icons.check_circle_rounded
                    : Icons.chevron_right_rounded,

                color: isSelected
                    ? blueColor
                    : mutedColor,

                size: 23,
              ),

            ],
          ),
        ),
      ),
    );
  }
}
