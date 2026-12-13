import 'package:flutter/material.dart';

class WelcomePage extends StatefulWidget {
  const WelcomePage({super.key, required this.onGetStarted});

  final ValueChanged<String> onGetStarted;

  @override
  State<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  void _handleGetStarted() {
    if (_formKey.currentState!.validate()) {
      widget.onGetStarted(_nameController.text.trim());
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    final screenWidth = MediaQuery.sizeOf(context).width;
    final illustrationSize = (screenWidth * 0.72).clamp(220.0, 285.0);

    return Scaffold(
      body: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {
          FocusScope.of(context).unfocus();
        },
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.manual,
                padding: const EdgeInsets.symmetric(horizontal: 26),
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: constraints.maxHeight),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(height: 25),

                      // Logo and Illustration
                      _buildIllustration(illustrationSize, colors),

                      const SizedBox(height: 30),

                      // App Name
                      Text(
                        'SMART WASTE',
                        textAlign: TextAlign.center,
                        style: textTheme.headlineLarge?.copyWith(
                          fontSize: 34,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 1.5,
                          color: colors.primary,
                        ),
                      ),

                      const SizedBox(height: 12),

                      // Tagline
                      Text(
                        'Make Waste Sorting Smarter',
                        textAlign: TextAlign.center,
                        style: textTheme.titleMedium?.copyWith(
                          fontSize: 18,
                          color: colors.primary.withValues(alpha: 0.85),
                        ),
                      ),

                      const SizedBox(height: 15),

                      // Description
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        child: Text(
                          'Discover a smarter way to identify and '
                          'classify waste materials using Artificial '
                          'Intelligence for a cleaner, greener future.',
                          textAlign: TextAlign.center,
                          style: textTheme.bodyMedium?.copyWith(
                            fontSize: 14,
                            height: 1.7,
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),

                      // Name Form
                      Form(
                        key: _formKey,
                        child: TextFormField(
                          controller: _nameController,
                          textCapitalization: TextCapitalization.words,
                          textInputAction: TextInputAction.done,
                          onFieldSubmitted: (_) => _handleGetStarted(),
                          decoration: InputDecoration(
                            hintText: 'Enter your first name',
                            labelText: 'Your First Name',
                            prefixIcon: Icon(
                              Icons.person_outline_rounded,
                              color: colors.primary,
                            ),
                            filled: true,
                            fillColor: colors.surface,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16),
                              borderSide: BorderSide.none,
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16),
                              borderSide: BorderSide(
                                color: colors.outlineVariant,
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16),
                              borderSide: BorderSide(
                                color: colors.primary,
                                width: 1.5,
                              ),
                            ),
                          ),
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'Please enter your first name';
                            }

                            if (value.trim().contains(' ')) {
                              return 'Please enter your first name only';
                            }

                            return null;
                          },
                        ),
                      ),

                      const SizedBox(height: 24),

                      // Feature Labels
                      Wrap(
                        alignment: WrapAlignment.center,
                        spacing: 24,
                        runSpacing: 12,
                        children: [
                          _buildFeature(
                            Icons.camera_alt_outlined,
                            'Upload',
                            colors,
                          ),
                          _buildFeature(
                            Icons.psychology_outlined,
                            'AI Powered',
                            colors,
                          ),
                          _buildFeature(
                            Icons.eco_outlined,
                            'Eco Friendly',
                            colors,
                          ),
                        ],
                      ),

                      const SizedBox(height: 30),

                      // Get Started Button
                      SizedBox(
                        width: double.infinity,
                        height: 58,
                        child: ElevatedButton(
                          onPressed: _handleGetStarted,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: colors.primary,
                            foregroundColor: colors.onPrimary,
                            elevation: 4,
                            shadowColor: colors.primary.withValues(alpha: 0.25),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'Get Started',
                                style: TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(width: 12),
                              Icon(Icons.arrow_forward_rounded),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),

                      // Footer
                      Text(
                        'A GREENER FUTURE STARTS WITH YOU',
                        textAlign: TextAlign.center,
                        style: textTheme.bodySmall?.copyWith(
                          fontSize: 10,
                          letterSpacing: 1.3,
                          fontWeight: FontWeight.w600,
                        ),
                      ),

                      const SizedBox(height: 15),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  // Illustration
  Widget _buildIllustration(double size, ColorScheme colors) {
    final scale = size / 285;

    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: size,
            height: size,
            decoration: const BoxDecoration(
              color: Color(0xFFE7F2E9),
              shape: BoxShape.circle,
            ),
          ),

          Container(
            width: size * (225 / 285),
            height: size * (225 / 285),
            decoration: const BoxDecoration(
              color: Color(0xFFD3E8D7),
              shape: BoxShape.circle,
            ),
          ),

          Container(
            width: size * (165 / 285),
            height: size * (165 / 285),
            decoration: BoxDecoration(
              color: colors.primary,
              borderRadius: BorderRadius.circular(42 * scale),
              boxShadow: [
                BoxShadow(
                  color: colors.primary.withValues(alpha: 0.2),
                  blurRadius: 22 * scale,
                  offset: Offset(0, 10 * scale),
                ),
              ],
            ),
            child: Icon(
              Icons.delete_outline_rounded,
              color: colors.onPrimary,
              size: 105 * scale,
            ),
          ),

          // Recycling Icon
          Positioned(
            top: 25 * scale,
            right: 20 * scale,
            child: Container(
              width: 65 * scale,
              height: 65 * scale,
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.recycling_rounded,
                color: colors.primary,
                size: 37 * scale,
              ),
            ),
          ),

          // Eco Icon
          Positioned(
            bottom: 32 * scale,
            left: 18 * scale,
            child: Container(
              width: 58 * scale,
              height: 58 * scale,
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.eco_rounded,
                color: colors.primary,
                size: 32 * scale,
              ),
            ),
          ),

          // AI Icon
          Positioned(
            bottom: 48 * scale,
            right: 12 * scale,
            child: Container(
              width: 48 * scale,
              height: 48 * scale,
              decoration: const BoxDecoration(
                color: Color(0xFFB8DCC0),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.auto_awesome,
                color: colors.primary,
                size: 25 * scale,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Feature Item
  Widget _buildFeature(IconData icon, String title, ColorScheme colors) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: colors.primary, size: 22),
        const SizedBox(height: 5),
        Text(
          title,
          style: TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w600,
            color: colors.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}
