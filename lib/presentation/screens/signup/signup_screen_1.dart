import 'package:flutter/material.dart';
import 'package:lp_zip_app/presentation/screens/signup/signup_screen_3.dart';
import 'package:lp_zip_app/presentation/themes/app_theme.dart';
import 'package:lp_zip_app/core/localization/strings.dart';
import 'package:lp_zip_app/presentation/widgets/animated_gradient_background.dart';
import 'package:lp_zip_app/presentation/widgets/glass_card.dart';

class SignUpScreen1 extends StatefulWidget {
  const SignUpScreen1({super.key});

  @override
  State<SignUpScreen1> createState() => _SignUpScreen1State();
}

class _SignUpScreen1State extends State<SignUpScreen1> {
  final _textController = TextEditingController();
  bool _isButtonEnabled = false;

  @override
  void initState() {
    super.initState();
    _textController.addListener(() {
      setState(() {
        _isButtonEnabled = _textController.text.isNotEmpty;
      });
    });
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Use theme for styling
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      // Animated metallic blue gradient background
      body: AnimatedGradientBackground(
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 24.0),
                child: GlassCard(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 32.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Modern title with glow
                        Text(
                          Strings.of(context).nicknameTitle,
                          style: textTheme.displayLarge?.copyWith(
                            fontSize: 28,
                            color: Colors.white,
                            shadows: [
                              Shadow(
                                color: AppTheme.metallicBlueEnd.withOpacity(0.7),
                                blurRadius: 12,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 8),
                        // Subtitle with subtle shadow
                        Text(
                          Strings.of(context).nicknameSubtitle,
                          style: textTheme.bodyLarge?.copyWith(
                            color: Colors.white.withOpacity(0.92),
                            shadows: [
                              const Shadow(
                                color: Colors.black26,
                                blurRadius: 8,
                                offset: Offset(0, 2),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 40),
                        // Nickname Input Field
                        TextField(
                          controller: _textController,
                          decoration: InputDecoration(
                            hintText: Strings.of(context).nicknameHint,
                          ),
                          autofocus: true,
                          style: textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
                        ),
                        const SizedBox(height: 32),
                        // Next Button
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: _isButtonEnabled
                                ? () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) => const SignUpScreen3()),
                                    );
                                  }
                                : null,
                            child: Text(Strings.of(context).next),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
} 