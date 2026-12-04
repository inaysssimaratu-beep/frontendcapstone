
import 'package:flutter/material.dart';
import '../../core/theme/app_theme_controller.dart';

class EditProfileScreen extends StatefulWidget {
  final String name;
  final String username;
  final String email;
  final String bio;

  const EditProfileScreen({
    super.key,
    this.name = 'Bulan Bintang Rembulan',
    this.username = '@bulan.learns',
    this.email = 'bulan@example.com',
    this.bio = 'Belajar Inggris biar bisa kuliah di luar negeri.',
  });

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  static const Color textColor = Color(0xFF202B45);
  static const Color mutedColor = Color(0xFF64748B);
  static const Color blue = Color(0xFF0593C6);

  final _formKey = GlobalKey<FormState>();

  late final TextEditingController nameController;
  late final TextEditingController usernameController;
  late final TextEditingController emailController;
  late final TextEditingController bioController;

  @override
  void initState() {
    super.initState();

    nameController = TextEditingController(text: widget.name);
    usernameController = TextEditingController(text: widget.username);
    emailController = TextEditingController(text: widget.email);
    bioController = TextEditingController(text: widget.bio);
  }

  @override
  void dispose() {
    nameController.dispose();
    usernameController.dispose();
    emailController.dispose();
    bioController.dispose();
    super.dispose();
  }

  void saveProfile() {
    if (!_formKey.currentState!.validate()) return;

    Navigator.pop(context, {
      'name': nameController.text.trim(),
      'username': usernameController.text.trim(),
      'email': emailController.text.trim(),
      'bio': bioController.text.trim(),
    });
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

        // FORM GLASS
        final formBackground = isLight
            ? Colors.white.withValues(alpha: 0.10)
            : const Color(0x33B7B7B7);

        final formBorder = isLight
            ? Border.all(
                color: Colors.white.withValues(alpha: 0.85),
                width: 0.8,
              )
            : null;

        // INPUT GLASS
        final fieldBackground = isLight
            ? Colors.white.withValues(alpha: 0.18)
            : const Color(0x33FCFCFC);

        // CANCEL BUTTON
        final cancelBackground = isLight
            ? Colors.white.withValues(alpha: 0.18)
            : const Color(0xFFEDF0F5);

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
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(
                  18, 8, 18, 24,
                ),

                child: Form(
                  key: _formKey,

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
                              color: mutedColor,
                            ),
                          ),

                          const Spacer(),

                          const Column(
                            children: [
                              Text(
                                'Edit Profile',
                                style: TextStyle(
                                  color: textColor,
                                  fontSize: 20,
                                  fontFamily: 'Poppins',
                                  fontWeight: FontWeight.w700,
                                ),
                              ),

                              Text(
                                'Update your personal information',
                                style: TextStyle(
                                  color: mutedColor,
                                  fontSize: 10,
                                  fontFamily: 'Poppins',
                                ),
                              ),
                            ],
                          ),

                          const Spacer(),

                          GestureDetector(
                            onTap: () => Navigator.pop(context),

                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 7,
                              ),

                              decoration: BoxDecoration(
                                color: cancelBackground,
                                borderRadius: BorderRadius.circular(16),
                              ),

                              child: const Text(
                                'Cancel',
                                style: TextStyle(
                                  color: mutedColor,
                                  fontSize: 11,
                                  fontFamily: 'Poppins',
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 28),

                      // PROFILE AVATAR
                      Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Container(
                            width: 140,
                            height: 140,

                            decoration: const BoxDecoration(
                              color: Color(0xFFEAE7FF),
                              shape: BoxShape.circle,
                            ),
                          ),

                          Positioned(
                            right: 0,
                            bottom: 0,

                            child: GestureDetector(
                              onTap: () {
                                // Fitur pilih foto ditambahkan nanti.
                              },

                              child: Container(
                                width: 36,
                                height: 36,

                                decoration: BoxDecoration(
                                  color: const Color(0xFF3457D5),
                                  shape: BoxShape.circle,

                                  border: Border.all(
                                    color: const Color(0xFFF6F8FC),
                                    width: 3,
                                  ),
                                ),

                                child: const Icon(
                                  Icons.camera_alt_rounded,
                                  color: Colors.white,
                                  size: 17,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 36),

                      // FORM CONTAINER
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(11),

                        decoration: BoxDecoration(
                          color: formBackground,
                          borderRadius: BorderRadius.circular(10),
                          border: formBorder,
                        ),

                        child: Column(
                          children: [

                            _buildField(
                              label: 'Nama',
                              controller: nameController,
                              hint: 'Masukkan nama lengkap',
                              fieldBackground: fieldBackground,
                            ),

                            const SizedBox(height: 9),

                            _buildField(
                              label: 'Username',
                              controller: usernameController,
                              hint: 'Masukkan username',
                              fieldBackground: fieldBackground,
                            ),

                            const SizedBox(height: 9),

                            _buildField(
                              label: 'Email',
                              controller: emailController,
                              hint: 'Masukkan email',
                              keyboardType: TextInputType.emailAddress,
                              fieldBackground: fieldBackground,
                              validator: (value) {
                                if (value == null ||
                                    value.trim().isEmpty) {
                                  return 'Email tidak boleh kosong';
                                }

                                if (!value.contains('@') ||
                                    !value.contains('.')) {
                                  return 'Format email tidak valid';
                                }

                                return null;
                              },
                            ),

                            const SizedBox(height: 9),

                            _buildField(
                              label: 'Bio',
                              controller: bioController,
                              hint: 'Ceritakan sedikit tentang dirimu',
                              maxLines: 3,
                              fieldBackground: fieldBackground,
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 16),

                      // SAVE BUTTON
                      SizedBox(
                        width: double.infinity,
                        height: 50,

                        child: ElevatedButton(
                          onPressed: saveProfile,

                          style: ElevatedButton.styleFrom(
                            backgroundColor: blue,
                            foregroundColor: Colors.white,
                            elevation: 0,

                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),

                          child: const Text(
                            'Save',
                            style: TextStyle(
                              fontSize: 15,
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildField({
    required String label,
    required TextEditingController controller,
    required String hint,
    required Color fieldBackground,
    int maxLines = 1,
    TextInputType keyboardType = TextInputType.text,
    String? Function(String?)? validator,
  }) {
    return Container(
      width: double.infinity,

      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 7,
      ),

      decoration: BoxDecoration(
        color: fieldBackground,
        borderRadius: BorderRadius.circular(10),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Text(
            label,
            style: const TextStyle(
              color: textColor,
              fontSize: 12,
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w500,
            ),
          ),

          TextFormField(
            controller: controller,
            validator: validator,
            keyboardType: keyboardType,
            maxLines: maxLines,

            style: const TextStyle(
              color: textColor,
              fontSize: 12,
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w400,
            ),

            decoration: const InputDecoration(
              hintText: null,
              isDense: true,
              contentPadding: EdgeInsets.only(top: 3),
              border: InputBorder.none,

              errorStyle: TextStyle(
                fontSize: 10,
                fontFamily: 'Poppins',
              ),
            ).copyWith(
              hintText: hint,
              hintStyle: const TextStyle(
                color: mutedColor,
                fontSize: 11,
                fontFamily: 'Poppins',
              ),
            ),
          ),
        ],
      ),
    );
  }
}
