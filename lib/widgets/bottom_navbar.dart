
import 'dart:ui';
import 'package:flutter/material.dart';


class BottomNavbar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const BottomNavbar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  static const Color activeColor = Color.fromARGB(255, 0, 0, 0);
  static const Color inactiveColor = Color.fromARGB(255, 233, 240, 255);

  final List<IconData> icons = const [
    Icons.home_outlined,
    Icons.chat_bubble_outline_rounded,
    Icons.assignment_outlined,
    Icons.person_outline_rounded,
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Align(
        alignment: Alignment.bottomCenter,
        child: Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: SizedBox(
            width: 300,
            height: 58,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(19),
              child: BackdropFilter(
                filter: ImageFilter.blur(
                  sigmaX: 15,
                  sigmaY: 15,
                ),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final itemWidth = constraints.maxWidth / 4;

                    return Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFF777777)
                            .withValues(alpha: 0.38),
                        borderRadius: BorderRadius.circular(19),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.25),
                          width: 1.2,
                        ),
                      ),
                      child: Stack(
                        children: [
                          AnimatedPositioned(
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeInOutCubic,
                            left: currentIndex * itemWidth + 5,
                            top: 4,
                            width: itemWidth - 10,
                            height: 48,
                            child: Container(
                              decoration: BoxDecoration(
                                color: const Color(0xFFF8F8F8),
                                borderRadius: BorderRadius.circular(14),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withValues(alpha: 0.15),
                                    blurRadius: 5,
                                    offset: const Offset(0, 2),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Row(
                            children: List.generate(4, (index) {
                              final isActive = currentIndex == index;

                              return Expanded(
                                child: GestureDetector(
                                  behavior: HitTestBehavior.opaque,
                                  onTap: () => onTap(index),
                                  child: SizedBox(
                                    height: 58,
                                    child: Center(
                                      child: AnimatedScale(
                                        duration: const Duration(
                                          milliseconds: 200,
                                        ),
                                        scale: isActive ? 1.05 : 1,
                                        child: Icon(
                                          icons[index],
                                          size: 24,
                                          color: isActive
                                              ? activeColor
                                              : inactiveColor,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            }),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
