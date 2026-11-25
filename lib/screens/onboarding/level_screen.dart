
import 'package:flutter/material.dart';
import 'finish_screen.dart';

class LevelScreen extends StatefulWidget {
  const LevelScreen({super.key});

  @override
  State<LevelScreen> createState() => _LevelScreenState();
}

class _LevelScreenState extends State<LevelScreen> {
  String? selectedLevel;

  final List<String> levels = [
    'Belum Pernah',
    'Sedikit',
    'Hapal',
  ];

  void nextPage() {
    if (selectedLevel == null) return;

    debugPrint('Level bahasa Inggris: $selectedLevel');

    // TODO: Simpan level ke UserProfile.

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const FinishScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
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
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              children: [
                const SizedBox(height: 115),

                // Pertanyaan dan maskot Nola.
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Image.asset(
                      'assets/images/nola_husky.png',
                      width: 52,
                      height: 50,
                      fit: BoxFit.contain,
                    ),

                    const SizedBox(width: 10),

                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: const Text(
                          'Seberapa jauh anda menguasai bahasa inggris',
                          style: TextStyle(
                            color: Color(0xFF202B45),
                            fontSize: 16,
                            height: 1.15,
                            fontFamily: 'Arimo',
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 32),

                // Pilihan level.
                ...levels.map((level) {
                  final bool isSelected = selectedLevel == level;

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedLevel = level;
                        });
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        width: double.infinity,
                        height: 40,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                        ),
                        alignment: Alignment.centerLeft,
                        decoration: BoxDecoration(
                          gradient: isSelected
                              ? const LinearGradient(
                                  colors: [
                                    Color(0xFF4D6BD4),
                                    Color(0xFF3457D5),
                                  ],
                                )
                              : const LinearGradient(
                                  begin: Alignment.centerLeft,
                                  end: Alignment.centerRight,
                                  colors: [
                                    Color(0xFF929BA8),
                                    Color(0xFF393C42),
                                  ],
                                ),
                          border: Border.all(
                            color: isSelected
                                ? const Color(0xFFBFCBFF)
                                : Colors.white,
                            width: isSelected ? 2 : 1,
                          ),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          level,
                          style: TextStyle(
                            color: isSelected
                                ? Colors.white
                                : const Color(0xFFFBF1E2),
                            fontSize: 16,
                            fontFamily: 'Poppins',
                          ),
                        ),
                      ),
                    ),
                  );
                }),

                const Spacer(),

                // Tombol Next.
                SizedBox(
                  width: double.infinity,
                  height: 40,
                  child: ElevatedButton(
                    onPressed:
                        selectedLevel == null ? null : nextPage,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF4D6BD4),
                      disabledBackgroundColor:
                          const Color(0xFF929BA8),
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    child: const Text(
                      'next',
                      style: TextStyle(
                        fontSize: 16,
                        fontFamily: 'Arimo',
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 12),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
