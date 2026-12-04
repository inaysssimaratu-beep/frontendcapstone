
import 'dart:async';
import 'package:flutter/material.dart';
import '../../core/theme/app_theme_controller.dart';
import '../../models/speaking_lesson.dart';

class SpeakingDetailScreen extends StatefulWidget {
  final SpeakingLesson lesson;

  const SpeakingDetailScreen({
    super.key,
    required this.lesson,
  });

  @override
  State<SpeakingDetailScreen> createState() =>
      _SpeakingDetailScreenState();
}

class _SpeakingDetailScreenState extends State<SpeakingDetailScreen> {
  static const Color textColor = Color(0xFF202B45);
  static const Color mutedColor = Color(0xFF64748B);
  static const Color blue = Color(0xFF0593C6);

  int currentParagraph = 0;
  int currentWord = 0;

  bool isPlaying = false;
  double playbackSpeed = 1.0;

  Timer? _wordTimer;

  List<SpeakingParagraph> get paragraphs =>
      widget.lesson.paragraphs;

  List<String> paragraphWords(int index) {
    if (index < 0 || index >= paragraphs.length) return [];

    final text = paragraphs[index].text.trim();

    if (text.isEmpty) return [];

    return text.split(RegExp(r'\s+'));
  }

  int get totalWords {
    return paragraphs.fold<int>(
      0,
      (total, paragraph) =>
          total + paragraph.text.trim().split(RegExp(r'\s+')).length,
    );
  }

  int get completedWords {
    int total = 0;

    for (int i = 0; i < currentParagraph; i++) {
      total += paragraphWords(i).length;
    }

    return total + currentWord + 1;
  }

  double get readingProgress {
    if (totalWords == 0) return 0;

    return (completedWords / totalWords).clamp(0.0, 1.0);
  }

  int get wordDuration {
    return (450 / playbackSpeed).round();
  }

  void togglePlay() {
    if (isPlaying) {
      _pausePlayback();
    } else {
      _startPlayback();
    }
  }

  void _startPlayback() {
    if (paragraphs.isEmpty) return;

    // Jika semua teks selesai, mulai kembali dari awal.
    if (currentParagraph == paragraphs.length - 1 &&
        currentWord >= paragraphWords(currentParagraph).length - 1) {
      currentParagraph = 0;
      currentWord = 0;
    }

    setState(() {
      isPlaying = true;
    });

    _wordTimer?.cancel();

    _wordTimer = Timer.periodic(
      Duration(milliseconds: wordDuration),
      (timer) {
        if (!mounted) {
          timer.cancel();
          return;
        }

        setState(() {
          final words = paragraphWords(currentParagraph);

          if (currentWord < words.length - 1) {
            currentWord++;
          } else if (currentParagraph < paragraphs.length - 1) {
            currentParagraph++;
            currentWord = 0;
          } else {
            timer.cancel();
            isPlaying = false;
            currentParagraph = paragraphs.length - 1;
            currentWord =
                paragraphWords(currentParagraph).length - 1;
          }
        });
      },
    );
  }

  void _pausePlayback() {
    _wordTimer?.cancel();

    setState(() {
      isPlaying = false;
    });
  }

  void nextParagraph() {
    _wordTimer?.cancel();

    if (currentParagraph < paragraphs.length - 1) {
      setState(() {
        currentParagraph++;
        currentWord = 0;
        isPlaying = false;
      });
    }
  }

  void previousParagraph() {
    _wordTimer?.cancel();

    if (currentParagraph > 0) {
      setState(() {
        currentParagraph--;
        currentWord = 0;
        isPlaying = false;
      });
    }
  }

  void selectParagraph(int index) {
    _wordTimer?.cancel();

    setState(() {
      currentParagraph = index;
      currentWord = 0;
      isPlaying = false;
    });
  }

  @override
  void dispose() {
    _wordTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final themeController = AppThemeController.instance;

    return AnimatedBuilder(
      animation: themeController,
      builder: (context, child) {
        final isLight =
            themeController.themeMode == ThemeMode.light;

        // BACKGROUND
        final backgroundColors = isLight
            ? const [
                Color(0xFF0593C6),
                Color(0xFFDFF5FA),
              ]
            : const [
                Color(0xFFF6F8FC),
                Color(0xFF252B38),
              ];

        // CONTENT CARD
        final contentCardColor = isLight
            ? Colors.white.withValues(alpha: 0.18)
            : const Color(0x33F6F8FC);

        final contentCardBorder = isLight
            ? Border.all(
                color: Colors.white.withValues(alpha: 0.85),
                width: 0.8,
              )
            : null;

        return Scaffold(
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
              child: Column(
                children: [
                  // HEADER
                  SizedBox(
                    height: 100,
                    child: Stack(
                      children: [
                        Positioned(
                          left: 16,
                          top: 12,
                          child: GestureDetector(
                            onTap: () {
                              _wordTimer?.cancel();
                              Navigator.pop(context);
                            },
                            child: const Icon(
                              Icons.arrow_back_ios_new_rounded,
                              size: 19,
                              color: mutedColor,
                            ),
                          ),
                        ),

                        Positioned(
                          left: 55,
                          right: 55,
                          top: 14,
                          child: Column(
                            children: [
                              Text(
                                widget.lesson.title,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  color: textColor,
                                  fontSize: 18,
                                  fontFamily: 'Poppins',
                                  fontWeight: FontWeight.w700,
                                ),
                              ),

                              const SizedBox(height: 2),

                              const Text(
                                'Baca dan ikuti setiap kata',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: textColor,
                                  fontSize: 13,
                                  fontFamily: 'Poppins',
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  // CONTENT CARD
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                      ),
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 22,
                        ),
                        decoration: BoxDecoration(
                          color: contentCardColor,
                          borderRadius: BorderRadius.circular(13),
                          border: contentCardBorder,
                        ),
                        child: paragraphs.isEmpty
                            ? const Center(
                                child: Text(
                                  'Belum ada teks latihan.',
                                  style: TextStyle(
                                    color: textColor,
                                    fontFamily: 'Poppins',
                                  ),
                                ),
                              )
                            : ListView.separated(
                                itemCount: paragraphs.length,
                                itemBuilder: (context, index) {
                                  final words = paragraphWords(index);
                                  final isCurrent =
                                      currentParagraph == index;

                                  return GestureDetector(
                                    onTap: () =>
                                        selectParagraph(index),
                                    child: Wrap(
                                      alignment: WrapAlignment.start,
                                      spacing: 3,
                                      runSpacing: 7,
                                      children: words.asMap().entries.map(
                                        (entry) {
                                          final wordIndex = entry.key;
                                          final word = entry.value;

                                          final isActive = isCurrent &&
                                              currentWord == wordIndex;

                                          return Container(
                                            padding:
                                                const EdgeInsets.symmetric(
                                              horizontal: 4,
                                              vertical: 2,
                                            ),
                                            decoration: BoxDecoration(
                                              color: isActive
                                                  ? blue.withValues(
                                                      alpha: 0.85,
                                                    )
                                                  : Colors.transparent,
                                              borderRadius:
                                                  const BorderRadius.only(
                                                topLeft: Radius.circular(3),
                                                topRight: Radius.circular(9),
                                                bottomLeft: Radius.circular(8),
                                                bottomRight: Radius.circular(3),
                                              ),
                                            ),
                                            child: Text(
                                              word,
                                              style: TextStyle(
                                                color: isActive
                                                    ? Colors.white
                                                    : textColor,
                                                fontSize: 14,
                                                height: 1.6,
                                                fontFamily: 'Poppins',
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                          );
                                        },
                                      ).toList(),
                                    ),
                                  );
                                },
                                separatorBuilder: (_, __) =>
                                    const SizedBox(height: 25),
                              ),
                      ),
                    ),
                  ),

                  // PLAYER SECTION
                  Padding(
                    padding: const EdgeInsets.fromLTRB(
                      20, 20, 20, 12,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Paragraf ${currentParagraph + 1} '
                          'dari ${paragraphs.length}',
                          style: const TextStyle(
                            color: textColor,
                            fontSize: 12,
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w600,
                          ),
                        ),

                        const SizedBox(height: 10),

                        ClipRRect(
                          borderRadius: BorderRadius.circular(5),
                          child: LinearProgressIndicator(
                            value: readingProgress,
                            minHeight: 4,
                            backgroundColor:
                                const Color(0xFFD9E0EF),
                            valueColor:
                                const AlwaysStoppedAnimation<Color>(blue),
                          ),
                        ),

                        const SizedBox(height: 14),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            const Text(
                              'Kecepatan',
                              style: TextStyle(
                                color: textColor,
                                fontSize: 11,
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.w600,
                              ),
                            ),

                            const SizedBox(width: 10),

                            DropdownButton<double>(
                              value: playbackSpeed,
                              dropdownColor: isLight
                                  ? const Color(0xFFDFF5FA)
                                  : null,
                              underline: const SizedBox(),
                              borderRadius: BorderRadius.circular(12),
                              icon: const Icon(
                                Icons.keyboard_arrow_down_rounded,
                                color: textColor,
                              ),
                              style: const TextStyle(
                                color: textColor,
                                fontSize: 12,
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.w600,
                              ),
                              items: const [
                                DropdownMenuItem(
                                  value: 0.5,
                                  child: Text('0.5x'),
                                ),
                                DropdownMenuItem(
                                  value: 0.75,
                                  child: Text('0.75x'),
                                ),
                                DropdownMenuItem(
                                  value: 1.0,
                                  child: Text('1.0x'),
                                ),
                                DropdownMenuItem(
                                  value: 1.25,
                                  child: Text('1.25x'),
                                ),
                                DropdownMenuItem(
                                  value: 1.5,
                                  child: Text('1.5x'),
                                ),
                              ],
                              onChanged: (value) {
                                if (value == null) return;

                                setState(() {
                                  playbackSpeed = value;
                                });

                                if (isPlaying) {
                                  _startPlayback();
                                }
                              },
                            ),
                          ],
                        ),

                        const SizedBox(height: 6),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              '00.00',
                              style: TextStyle(
                                color: mutedColor,
                                fontSize: 9,
                                fontFamily: 'Poppins',
                              ),
                            ),

                            Text(
                              '${widget.lesson.duration} min',
                              style: const TextStyle(
                                color: mutedColor,
                                fontSize: 9,
                                fontFamily: 'Poppins',
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 14),

                        Row(
                          children: [
                            IconButton(
                              onPressed: previousParagraph,
                              icon: const Icon(
                                Icons.skip_previous_rounded,
                                color: mutedColor,
                                size: 25,
                              ),
                            ),

                            const Spacer(),

                            GestureDetector(
                              onTap: togglePlay,
                              child: Container(
                                width: 42,
                                height: 42,
                                decoration: const BoxDecoration(
                                  color: blue,
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  isPlaying
                                      ? Icons.pause_rounded
                                      : Icons.play_arrow_rounded,
                                  color: Colors.white,
                                  size: 27,
                                ),
                              ),
                            ),

                            const Spacer(),

                            IconButton(
                              onPressed: nextParagraph,
                              icon: const Icon(
                                Icons.skip_next_rounded,
                                color: mutedColor,
                                size: 25,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 16),

                        SizedBox(
                          width: double.infinity,
                          height: 45,
                          child: ElevatedButton(
                            onPressed: () {
                              _wordTimer?.cancel();
                              Navigator.pop(context, true);
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: blue,
                              foregroundColor: Colors.white,
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                            ),
                            child: const Text(
                              'Selesaikan Materi',
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.w600,
                              ),
                            ),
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
      },
    );
  }
}
