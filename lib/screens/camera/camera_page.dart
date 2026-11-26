
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';

class CameraPage extends StatefulWidget {
  final List<CameraDescription> cameras;

  const CameraPage({
    super.key,
    required this.cameras,
  });

  @override
  State<CameraPage> createState() => _CameraPageState();
}

class _CameraPageState extends State<CameraPage> {
  CameraController? _controller;

  bool _isCameraReady = false;
  String? _cameraError;

  // CAMERA MODE
  bool _isTranslateMode = false;

  // Daftar ekspresi Nola
  final List<String> _nolaImages = [
    'images/husky_bingung.png',
    'images/husky_bintang.png',
    'images/husky_kacamata.png',
    'images/husky_kaget.png',
    'images/husky_malu.png',
    'images/husky_marah.png',
    'images/husky_mikir.png',
    'images/husky_seneng.png',
    'images/nola_seneng.png',
    'images/husky_belakang.png',
    'images/husky_diem.png',
    'images/husky_tidur.png',
  ];

  int _currentImageIndex = 0;

  final int _stickerCount = 5;

  final List<Offset> _stickerPositions = [
    const Offset(0.05, 0.15),
    const Offset(0.68, 0.20),
    const Offset(0.38, 0.38),
    const Offset(0.08, 0.62),
    const Offset(0.70, 0.65),
  ];

  @override
  void initState() {
    super.initState();
    _initializeCamera();
  }

  // INITIALIZE CAMERA
  Future<void> _initializeCamera() async {
    try {
      final frontCamera = widget.cameras.firstWhere(
        (camera) =>
            camera.lensDirection == CameraLensDirection.front,
      );

      final controller = CameraController(
        frontCamera,
        ResolutionPreset.high,
        enableAudio: false,
      );

      await controller.initialize();

      if (!mounted) {
        await controller.dispose();
        return;
      }

      setState(() {
        _controller = controller;
        _isCameraReady = true;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _cameraError = 'Kamera tidak dapat diakses.';
      });
    }
  }

  // CHANGE NOLA EXPRESSION
  void _changeStickerPosition() {
    if (_isTranslateMode) return;

    setState(() {
      _currentImageIndex =
          (_currentImageIndex + 1) % _nolaImages.length;
    });
  }

  // CHANGE CAMERA MODE
  void _changeMode(bool translate) {
    setState(() {
      _isTranslateMode = translate;
    });
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF17191F),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final screenWidth = constraints.maxWidth;
            final screenHeight = constraints.maxHeight;

            return ClipRRect(
              borderRadius: BorderRadius.circular(22),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  // LIVE CAMERA
                  _buildCameraPreview(),

                  // DARK GRADIENT
                  const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Color(0x33000000),
                          Colors.transparent,
                          Colors.transparent,
                          Color(0x44000000),
                        ],
                        stops: [0.0, 0.18, 0.75, 1.0],
                      ),
                    ),
                  ),

                  // BACK BUTTON
                  Positioned(
                    top: 12,
                    left: 12,
                    child: _buildBackButton(),
                  ),

                  // MODE TOGGLE & CAMERA STATUS
                  Positioned(
                    top: 12,
                    left: 76,
                    right: 12,
                    child: Row(
                      children: [
                        Expanded(
                          child: _buildModeToggle(),
                        ),
                        const SizedBox(width: 8),
                        _buildCameraStatus(),
                      ],
                    ),
                  ),

                  // NOLA STICKERS
                  if (_isCameraReady && !_isTranslateMode)
                    ...List.generate(_stickerCount, (index) {
                      final position = _stickerPositions[index];

                      return Positioned(
                        left: screenWidth * position.dx,
                        top: screenHeight * position.dy,
                        child: AnimatedSwitcher(
                          duration: const Duration(milliseconds: 400),
                          transitionBuilder: (child, animation) {
                            return ScaleTransition(
                              scale: animation,
                              child: FadeTransition(
                                opacity: animation,
                                child: child,
                              ),
                            );
                          },
                          child: Image.asset(
                            _nolaImages[_currentImageIndex],
                            key: ValueKey(
                              '${_currentImageIndex}_$index',
                            ),
                            width: 85,
                            height: 85,
                            fit: BoxFit.contain,
                          ),
                        ),
                      );
                    }),

                  // TRANSLATE MODE PLACEHOLDER
                  if (_isTranslateMode)
                    Center(
                      child: Container(
                        margin: const EdgeInsets.all(24),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 18,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.55),
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.12),
                          ),
                        ),
                        child: const Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.translate,
                              color: Colors.white,
                              size: 32,
                            ),
                            SizedBox(height: 10),
                            Text(
                              'Translate Mode',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 17,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            SizedBox(height: 5),
                            Text(
                              'Mode penerjemah siap digunakan.',
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 12,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    ),

                  // BOTTOM CAMERA BUTTON
                  Positioned(
                    bottom: 28,
                    left: 0,
                    right: 0,
                    child: Center(
                      child: _buildStickerButton(),
                    ),
                  ),

                  // CAMERA ERROR
                  if (_cameraError != null)
                    Center(
                      child: Container(
                        margin: const EdgeInsets.all(24),
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.75),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Text(
                          _cameraError!,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  // CAMERA PREVIEW
  Widget _buildCameraPreview() {
    if (!_isCameraReady || _controller == null) {
      return const ColoredBox(
        color: Color(0xFF252B38),
        child: Center(
          child: CircularProgressIndicator(
            color: Colors.white,
          ),
        ),
      );
    }

    return ClipRect(
      child: CameraPreview(_controller!),
    );
  }

  // BACK BUTTON
  Widget _buildBackButton() {
    return Material(
      color: Colors.black.withValues(alpha: 0.25),
      shape: const CircleBorder(),
      child: IconButton(
        onPressed: () => Navigator.maybePop(context),
        icon: const Icon(
          Icons.arrow_back,
          color: Colors.white,
          size: 23,
        ),
      ),
    );
  }

  // MODE TOGGLE
  Widget _buildModeToggle() {
    return Container(
      height: 44,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.35),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.15),
        ),
      ),
      child: Row(
        children: [
          _buildModeItem(
            title: 'Expression',
            icon: Icons.emoji_emotions_outlined,
            isSelected: !_isTranslateMode,
            onTap: () => _changeMode(false),
          ),
          _buildModeItem(
            title: 'Translate',
            icon: Icons.translate,
            isSelected: _isTranslateMode,
            onTap: () => _changeMode(true),
          ),
        ],
      ),
    );
  }

  // MODE ITEM
  Widget _buildModeItem({
    required String title,
    required IconData icon,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeInOut,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: isSelected
                ? Colors.white.withValues(alpha: 0.22)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(25),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                color: Colors.white,
                size: 17,
              ),
              const SizedBox(width: 5),
              Flexible(
                child: Text(
                  title,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // CAMERA STATUS
  Widget _buildCameraStatus() {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 11,
        vertical: 7,
      ),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.30),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 7,
            height: 7,
            decoration: const BoxDecoration(
              color: Color(0xFF65E69A),
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 7),
          const Text(
            'Camera Active',
            style: TextStyle(
              color: Colors.white,
              fontSize: 11,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  // BOTTOM BUTTON
  Widget _buildStickerButton() {
    return GestureDetector(
      onTap: _isTranslateMode
          ? null
          : _changeStickerPosition,
      child: Container(
        width: 76,
        height: 76,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white,
          border: Border.all(
            color: Colors.white,
            width: 5,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.25),
              blurRadius: 12,
              spreadRadius: 2,
            ),
          ],
        ),
        child: Container(
          margin: const EdgeInsets.all(5),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: const Color(0xFF252B38),
              width: 2,
            ),
          ),
        ),
      ),
    );
  }
}
