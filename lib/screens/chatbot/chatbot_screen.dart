
import 'package:flutter/material.dart';
import '../../core/theme/app_theme_controller.dart';

class ChatbotScreen extends StatefulWidget {
  const ChatbotScreen({super.key});

  @override
  State<ChatbotScreen> createState() => _ChatbotScreenState();
}

class _ChatbotScreenState extends State<ChatbotScreen> {
  static const Color textColor = Color(0xFF202B45);
  static const Color mutedColor = Color(0xFF64748B);
  static const Color blue = Color(0xFF0593C6);

  final TextEditingController messageController =
      TextEditingController();

  final ScrollController scrollController =
      ScrollController();

  final List<Map<String, dynamic>> messages = [
    {
      'text': 'Hai kamu bisa bantu aku ga',
      'isUser': true,
    },
    {
      'text': 'Boleh saja mau aku bantu apa yah',
      'isUser': false,
    },
  ];

  void sendMessage() {
    final text = messageController.text.trim();

    if (text.isEmpty) return;

    setState(() {
      messages.add({
        'text': text,
        'isUser': true,
      });

      messageController.clear();
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (scrollController.hasClients) {
        scrollController.animateTo(
          scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });

    // Sementara menggunakan balasan dummy.
    Future.delayed(const Duration(milliseconds: 700), () {
      if (!mounted) return;

      setState(() {
        messages.add({
          'text': 'Menarik! Bisa ceritakan lebih lanjut?',
          'isUser': false,
        });
      });

      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (scrollController.hasClients) {
          scrollController.animateTo(
            scrollController.position.maxScrollExtent,
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeOut,
          );
        }
      });
    });
  }

  @override
  void dispose() {
    messageController.dispose();
    scrollController.dispose();
    super.dispose();
  }

  Widget messageBubble(
    Map<String, dynamic> message, {
    required Color bubbleColor,
    required Color bubbleBorder,
  }) {
    final bool isUser = message['isUser'] as bool;

    return Align(
      alignment:
          isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        constraints: const BoxConstraints(maxWidth: 290),
        margin: const EdgeInsets.symmetric(vertical: 7),
        padding: const EdgeInsets.symmetric(
          horizontal: 13,
          vertical: 12,
        ),
        decoration: BoxDecoration(
          color: bubbleColor,
          border: Border.all(
            color: bubbleBorder,
          ),
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(22),
            topRight: const Radius.circular(22),
            bottomLeft: Radius.circular(isUser ? 22 : 4),
            bottomRight: Radius.circular(isUser ? 4 : 22),
          ),
        ),
        child: Text(
          message['text'] as String,
          style: const TextStyle(
            color: textColor,
            fontSize: 13,
            fontFamily: 'Poppins',
            fontWeight: FontWeight.w400,
          ),
        ),
      ),
    );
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
                Colors.white,
                Color(0xFF252B38),
              ];

        // HEADER GLASS
        final headerBackground = isLight
            ? Colors.white.withValues(alpha: 0.10)
            : Colors.white.withValues(alpha: 0.12);

        final headerBorder = isLight
            ? Colors.white.withValues(alpha: 0.85)
            : Colors.white.withValues(alpha: 0.7);

        // CHAT BUBBLE
        final bubbleColor = isLight
            ? Colors.white.withValues(alpha: 0.18)
            : Colors.white.withValues(alpha: 0.18);

        final bubbleBorder = isLight
            ? Colors.white.withValues(alpha: 0.85)
            : Colors.white.withValues(alpha: 0.15);

        // MESSAGE INPUT
        final inputBackground = isLight
            ? Colors.white.withValues(alpha: 0.18)
            : const Color(0x33EAE7FF);

        final inputBorder = isLight
            ? Colors.white.withValues(alpha: 0.85)
            : Colors.white.withValues(alpha: 0.15);

        return Scaffold(
          resizeToAvoidBottomInset: true,
          backgroundColor: backgroundColors.last,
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
                  Container(
                    height: 65,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                    ),
                    decoration: BoxDecoration(
                      color: headerBackground,
                      border: Border(
                        bottom: BorderSide(
                          color: headerBorder,
                          width: 1.5,
                        ),
                      ),
                    ),
                    child: Row(
                      children: [
                        IconButton(
                          onPressed: () =>
                              Navigator.maybePop(context),
                          icon: const Icon(
                            Icons.arrow_back_ios_new_rounded,
                            size: 19,
                            color: textColor,
                          ),
                        ),

                        const SizedBox(width: 5),

                        const Text(
                          'Chatbot',
                          style: TextStyle(
                            color: textColor,
                            fontSize: 19,
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w600,
                          ),
                        ),

                        const Spacer(),

                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: blue,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Text(
                            'Free chat',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // CHAT MESSAGES
                  Expanded(
                    child: ListView.builder(
                      controller: scrollController,
                      padding: const EdgeInsets.fromLTRB(
                        10,
                        45,
                        10,
                        20,
                      ),
                      itemCount: messages.length,
                      itemBuilder: (context, index) {
                        return messageBubble(
                          messages[index],
                          bubbleColor: bubbleColor,
                          bubbleBorder: bubbleBorder,
                        );
                      },
                    ),
                  ),

                  // MESSAGE INPUT
                  Container(
                    margin: const EdgeInsets.fromLTRB(
                      10,
                      0,
                      10,
                      12,
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 9,
                    ),
                    decoration: BoxDecoration(
                      color: inputBackground,
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(14),
                        topRight: Radius.circular(14),
                        bottomLeft: Radius.circular(36),
                        bottomRight: Radius.circular(36),
                      ),
                      border: Border.all(
                        color: inputBorder,
                      ),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Expanded(
                          child: TextField(
                            controller: messageController,
                            minLines: 1,
                            maxLines: 4,
                            style: const TextStyle(
                              color: textColor,
                              fontSize: 13,
                              fontFamily: 'Poppins',
                            ),
                            decoration: const InputDecoration(
                              hintText: 'ask anything......',
                              hintStyle: TextStyle(
                                color: mutedColor,
                                fontSize: 12,
                                fontFamily: 'Poppins',
                              ),
                              border: InputBorder.none,
                              contentPadding: EdgeInsets.symmetric(
                                horizontal: 2,
                                vertical: 9,
                              ),
                            ),
                            onSubmitted: (_) => sendMessage(),
                          ),
                        ),

                        const SizedBox(width: 8),

                        GestureDetector(
                          onTap: sendMessage,
                          child: Container(
                            width: 38,
                            height: 38,
                            decoration: const BoxDecoration(
                              color: Color(0xFFFBF0E1),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.arrow_upward_rounded,
                              color: mutedColor,
                              size: 22,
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
