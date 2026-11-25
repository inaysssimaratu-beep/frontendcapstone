
import 'dart:async';
import 'package:flutter/material.dart';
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

  int currentSentence = 0;
  int currentWord = 0;
  bool isPlaying = false;
  double playbackSpeed = 1.0;

  int get wordDuration {
    return (450 / playbackSpeed).round();
  }

  Timer? _wordTimer;

  List<SpeakingSentence> get sentences => widget.lesson.sentences;

  void togglePlay() {
    if (isPlaying) {
      _pausePlayback();
    } else {
      _startPlayback();
    }
  }

  void _startPlayback() {
    if (sentences.isEmpty) return;

    // Jika sudah selesai, mulai lagi dari awal.
    if (currentSentence == sentences.length - 1 &&
        currentWord >= sentences.last.english.split(' ').length) {
      currentSentence = 0;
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
          final words =
              sentences[currentSentence].english.split(' ');

          if (currentWord < words.length - 1) {
            currentWord++;
          } else {
            // Kalimat selesai, lanjut ke kalimat berikutnya.
            if (currentSentence < sentences.length - 1) {
              currentSentence++;
              currentWord = 0;
            } else {
              // Semua kalimat selesai.
              timer.cancel();
              isPlaying = false;
              currentSentence = sentences.length - 1;
              currentWord = words.length - 1;
            }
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

  void nextSentence() {
    _wordTimer?.cancel();

    if (currentSentence < sentences.length - 1) {
      setState(() {
        currentSentence++;
        currentWord = 0;
        isPlaying = false;
      });
    }
  }

  void previousSentence() {
    _wordTimer?.cancel();

    if (currentSentence > 0) {
      setState(() {
        currentSentence--;
        currentWord = 0;
        isPlaying = false;
      });
    }
  }

  @override
  void dispose() {
    _wordTimer?.cancel();
    super.dispose();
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
                            'Dengarkan, lalu ikuti',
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
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 22,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0x33F6F8FC),
                      borderRadius: BorderRadius.circular(13),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: List.generate(
                        sentences.length,
                        (index) {
                          final sentence = sentences[index];
                          final isCurrent = currentSentence == index;
                          final words = sentence.english.split(' ');

                          return GestureDetector(
                            onTap: () {
                              _wordTimer?.cancel();

                              setState(() {
                                currentSentence = index;
                                currentWord = 0;
                                isPlaying = false;
                              });
                            },
                            child: Column(
                              children: [
                                Wrap(
                                  alignment: WrapAlignment.center,
                                  spacing: 4,
                                  runSpacing: 8,
                                  children: words.asMap().entries.map(
                                    (entry) {
                                      final wordIndex = entry.key;
                                      final word = entry.value;

                                      final isActive = isCurrent &&
                                          currentWord == wordIndex;

                                      return Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 5,
                                          vertical: 2,
                                        ),
                                        decoration: BoxDecoration(
                                          color: isActive
                                              ? blue.withValues(alpha: 0.85)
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
                                            fontSize: 15,
                                            fontFamily: 'Poppins',
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      );
                                    },
                                  ).toList(),
                                ),
                                const SizedBox(height: 5),
                                Text(
                                  sentence.indonesian,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    color: textColor,
                                    fontSize: 13,
                                    fontFamily: 'Poppins',
                                    fontWeight: FontWeight.w400,
                                  ),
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

              // PLAYER SECTION
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Kalimat ${currentSentence + 1} dari ${sentences.length}',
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
                        value: (currentSentence + 1) / sentences.length,
                        minHeight: 4,
                        backgroundColor: const Color(0xFFD9E0EF),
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
                            DropdownMenuItem(value: 0.5, child: Text('0.5x')),
                            DropdownMenuItem(value: 0.75, child: Text('0.75x')),
                            DropdownMenuItem(value: 1.0, child: Text('1.0x')),
                            DropdownMenuItem(value: 1.25, child: Text('1.25x')),
                            DropdownMenuItem(value: 1.5, child: Text('1.5x')),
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

                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '00.00',
                          style: TextStyle(
                            color: mutedColor,
                            fontSize: 9,
                            fontFamily: 'Poppins',
                          ),
                        ),
                        Text(
                          '02.00',
                          style: TextStyle(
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
                          onPressed: previousSentence,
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
                          onPressed: nextSentence,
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
  }
}
