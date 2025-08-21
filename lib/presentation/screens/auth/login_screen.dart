import 'package:flutter/material.dart';
import 'package:lp_zip_app/presentation/screens/signup/signup_screen_2.dart';
import 'package:lp_zip_app/presentation/themes/app_theme.dart';
import 'package:lp_zip_app/services/auth_service.dart';
import 'package:lp_zip_app/presentation/screens/admin/admin_screen.dart';
import 'package:lp_zip_app/core/localization/strings.dart';

// Remove image placeholders from the login page per request.

// Helper widget to load an image with a placeholder if missing
class SafeImage extends StatelessWidget {
  final String assetPath;
  final double width;
  final double height;
  final BoxFit fit;
  const SafeImage({
    super.key,
    required this.assetPath,
    this.width = 80,
    this.height = 80,
    this.fit = BoxFit.contain,
  });

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      assetPath,
      width: width,
      height: height,
      fit: fit,
      errorBuilder: (context, error, stackTrace) {
        // Show a default icon if the image is missing
        return Container(
          width: width,
          height: height,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.2),
            borderRadius: BorderRadius.circular(16),
          ),
          child: const Icon(Icons.image_not_supported, size: 40, color: Colors.grey),
        );
      },
    );
  }
}

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> with SingleTickerProviderStateMixin {
  final TextEditingController _secretController = TextEditingController();
  bool _showSecretField = false;

  // Animation controller for the animated gradient background
  late AnimationController _gradientController;

  @override
  void initState() {
    super.initState();
    _gradientController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _secretController.dispose();
    _gradientController.dispose();
    super.dispose();
  }

  void _checkSecretCommand(String value) {
    if (value.trim() == '__admin__') {
      // Navigate to the admin screen if the secret command is entered
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const AdminScreen()),
      );
      _secretController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final authService = AuthService();
    final brightness = Theme.of(context).brightness;

    return Scaffold(
      // Animated metallic blue gradient background
      body: AnimatedBuilder(
        animation: _gradientController,
        builder: (context, child) {
          // Animate the gradient stops for a dynamic effect
          final t = _gradientController.value;
          return Stack(
            children: [
              // Animated gradient background
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Color.lerp(AppTheme.metallicBlueStart, AppTheme.metallicBlueEnd, t)!,
                      Color.lerp(AppTheme.metallicBlueEnd, AppTheme.metallicBlueStart, t)!,
                    ],
                  ),
                ),
              ),
              // Top-right invisible admin button
              Positioned(
                top: 8,
                right: 8,
                child: GestureDetector(
                  onLongPress: () {
                    setState(() {
                      _showSecretField = !_showSecretField;
                    });
                  },
                  child: const SizedBox(
                    width: 40,
                    height: 40,
                    child: Icon(Icons.lock_outline, color: Colors.transparent), // Invisible but tappable
                  ),
                ),
              ),
              // Centered glassmorphism login card
              Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 40),
                  constraints: const BoxConstraints(maxWidth: 400),
                  decoration: BoxDecoration(
                    color: brightness == Brightness.dark
                        ? Colors.white.withOpacity(0.08)
                        : Colors.white.withOpacity(0.35),
                    borderRadius: BorderRadius.circular(32),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.10),
                        blurRadius: 32,
                        offset: const Offset(0, 8),
                      ),
                    ],
                    border: Border.all(
                      color: Colors.white.withOpacity(0.18),
                      width: 1.5,
                    ),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // App title instead of a placeholder logo image
                      Text(
                        Strings.of(context).appName,
                        textAlign: TextAlign.center,
                        style: textTheme.displayLarge?.copyWith(
                          fontSize: 32,
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                          shadows: [
                            Shadow(
                              color: AppTheme.metallicBlueEnd.withOpacity(0.7),
                              blurRadius: 12,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),
                      // Subtitle with subtle shadow
                      Text(
                        Strings.of(context).loginSubtitle,
                        textAlign: TextAlign.center,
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
                      const SizedBox(height: 48),
                      // Social Login Buttons
                      _SocialLoginButton(
                        text: Strings.of(context).loginStartKakao,
                        color: const Color(0xFFFEE500),
                        textColor: const Color(0xFF191919),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => const SignUpScreen2()),
                          );
                        },
                      ),
                      const SizedBox(height: 12),
                      _SocialLoginButton(
                        text: Strings.of(context).loginStartNaver,
                        color: const Color(0xFF03C75A),
                        textColor: Colors.white,
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => const SignUpScreen2()),
                          );
                        },
                      ),
                      const SizedBox(height: 12),
                      _SocialLoginButton(
                        text: Strings.of(context).loginStartGoogle,
                        color: Colors.white,
                        textColor: Colors.black87,
                        useBorder: true,
                        onPressed: () async {
                          final userCredential = await authService.signInWithGoogle();
                          if (userCredential != null && context.mounted) {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => const SignUpScreen2()),
                            );
                          } else if (context.mounted) {
                            // Show a snackbar if sign-in fails or is cancelled
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(Strings.of(context).loginGoogleFailed),
                                backgroundColor: Colors.red,
                              ),
                            );
                          }
                        },
                      ),
                      const SizedBox(height: 12),
                      _SocialLoginButton(
                        text: Strings.of(context).loginStartApple,
                        color: Colors.black,
                        textColor: Colors.white,
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => const SignUpScreen2()),
                          );
                        },
                      ),
                      // Hidden TextField for secret admin command
                      if (_showSecretField)
                        Padding(
                          padding: const EdgeInsets.only(top: 16.0),
                          child: TextField(
                            controller: _secretController,
                            onSubmitted: _checkSecretCommand,
                            decoration: const InputDecoration(
                              hintText: 'Enter secret command...', // English hint
                            ),
                            obscureText: true,
                            style: const TextStyle(fontSize: 12),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

// Update the social login button for more depth, shadow, and hover/tap effects
class _SocialLoginButton extends StatefulWidget {
  const _SocialLoginButton({
    required this.text,
    required this.onPressed,
    required this.color,
    required this.textColor,
    this.useBorder = false,
  });

  final String text;
  final VoidCallback onPressed;
  final Color color;
  final Color textColor;
  final bool useBorder;

  @override
  State<_SocialLoginButton> createState() => _SocialLoginButtonState();
}

class _SocialLoginButtonState extends State<_SocialLoginButton> {
  bool _isHovering = false;
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovering = true),
      onExit: (_) => setState(() => _isHovering = false),
      child: GestureDetector(
        onTapDown: (_) => setState(() => _isPressed = true),
        onTapUp: (_) => setState(() => _isPressed = false),
        onTapCancel: () => setState(() => _isPressed = false),
        child: AnimatedScale(
          scale: _isHovering || _isPressed ? 1.04 : 1.0,
          duration: const Duration(milliseconds: 120),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                if (_isHovering || _isPressed)
                  BoxShadow(
                    color: widget.color.withOpacity(0.28),
                    blurRadius: 18,
                    offset: const Offset(0, 6),
                  ),
                BoxShadow(
                  color: Colors.black.withOpacity(0.06),
                  blurRadius: 2,
                  offset: const Offset(0, 1),
                ),
              ],
            ),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: widget.color,
                foregroundColor: widget.textColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: widget.useBorder
                      ? const BorderSide(color: Color(0xFFE5E5EA), width: 1)
                      : BorderSide.none,
                ),
                padding: const EdgeInsets.symmetric(vertical: 16),
                elevation: 0,
                shadowColor: Colors.transparent,
              ),
              onPressed: widget.onPressed,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // No icon per request; text-only button
                  const SizedBox(width: 12),
                  Text(
                    widget.text,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: widget.textColor,
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
} 