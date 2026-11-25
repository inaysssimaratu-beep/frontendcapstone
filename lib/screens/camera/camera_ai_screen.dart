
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

  // Indeks ekspresi yang sedang digunakan
  int _currentImageIndex = 0;

  // Jumlah stiker Nola
  final int _stickerCount = 5;

  // Posisi masing-masing stiker
  final List<Offset> _stickerPositions = [
    const Offset(0.05, 0.15), // Kiri atas
    const Offset(0.68, 0.20), // Kanan atas
    const Offset(0.38, 0.38), // Tengah
    const Offset(0.08, 0.62), // Kiri bawah
    const Offset(0.70, 0.65), // Kanan bawah
  ];

  @override
  void initState() {
    super.initState();
    _initializeCamera();
  }

  // Inisialisasi kamera depan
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

  // Mengganti seluruh ekspresi Nola sekaligus
  void _changeStickerPosition() {
    setState(() {
      _currentImageIndex =
          (_currentImageIndex + 1) % _nolaImages.length;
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

                  // NOLA STICKERS
                  if (_isCameraReady)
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
                            key: ValueKey('${_currentImageIndex}_$index'),
                            width: 85,
                            height: 85,
                            fit: BoxFit.contain,
                          ),
                        ),
                      );
                    }),

                  // CAMERA STATUS
                  Positioned(
                    top: 18,
                    right: 16,
                    child: _buildCameraStatus(),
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

  // BUTTON TO CHANGE NOLA EXPRESSION
  Widget _buildStickerButton() {
    return GestureDetector(
      onTap: _changeStickerPosition,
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
