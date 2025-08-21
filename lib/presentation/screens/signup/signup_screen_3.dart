import 'package:flutter/material.dart';
import 'package:lp_zip_app/presentation/screens/home/home_screen.dart' show HomeScreen;
import 'package:lp_zip_app/presentation/themes/app_theme.dart';
import 'package:lp_zip_app/presentation/widgets/animated_gradient_background.dart';
import 'package:lp_zip_app/presentation/widgets/glass_card.dart';
import 'package:lp_zip_app/core/localization/strings.dart';

class SignUpScreen3 extends StatefulWidget {
  final bool isFromMyPage;

  const SignUpScreen3({super.key, this.isFromMyPage = false});

  @override
  _SignUpScreen3State createState() => _SignUpScreen3State();
}

class _SignUpScreen3State extends State<SignUpScreen3> {
  String? _selectedHomeType;
  final List<String> _homeTypes = ['아파트', '타운하우스', '단독주택', '기타'];

  @override
  Widget build(BuildContext context) {
    // Use theme for styling
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      // Match SignUp 1 & 2: animated gradient background and glass card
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
                        // Title to align with other sign-up pages (white with subtle glow)
                        Text(
                          Strings.of(context).homeInfoTitle,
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
                        // Subtitle with subtle shadow for legibility
                        Text(
                          Strings.of(context).homeInfoSubtitle,
                          style: textTheme.bodyLarge?.copyWith(
                            color: Colors.white.withOpacity(0.92),
                            shadows: const [
                              Shadow(color: Colors.black26, blurRadius: 8, offset: Offset(0, 2)),
                            ],
                          ),
                        ),
                        const SizedBox(height: 32),
                        // Two-column choice buttons that evenly fill the available width.
                        // Using LayoutBuilder ensures we use the card's inner width, not screen width.
                        LayoutBuilder(
                          builder: (context, constraints) {
                            const double spacing = 12.0;
                            const int columns = 2;
                            // Compute each item width precisely within the card
                            final double itemWidth =
                                (constraints.maxWidth - spacing * (columns - 1)) / columns;
                            return Wrap(
                              spacing: spacing,
                              runSpacing: spacing,
                              children: _homeTypes.map((type) {
                                final bool isSelected = _selectedHomeType == type;
                                return SizedBox(
                                  width: itemWidth,
                                  // Give each button a consistent, larger height for visual balance
                                  child: OutlinedButton(
                                    onPressed: () {
                                      setState(() {
                                        _selectedHomeType = type;
                                      });
                                    },
                                    style: OutlinedButton.styleFrom(
                                      minimumSize: const Size.fromHeight(64), // Taller buttons
                                      backgroundColor: isSelected
                                          ? AppTheme.primaryColor.withOpacity(0.1)
                                          : AppTheme.surfaceColor,
                                      side: BorderSide(
                                        color: isSelected
                                            ? AppTheme.primaryColor
                                            : const Color(0xFFE5E5EA),
                                        width: isSelected ? 2 : 1,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                    ),
                                    child: Text(
                                      type,
                                      textAlign: TextAlign.center,
                                      style: textTheme.bodyLarge?.copyWith(
                                        color: isSelected
                                            ? AppTheme.primaryColor
                                            : AppTheme.textColor,
                                        fontWeight:
                                            isSelected ? FontWeight.bold : FontWeight.normal,
                                      ),
                                    ),
                                  ),
                                );
                              }).toList(),
                            );
                          },
                        ),
                        const SizedBox(height: 24),
                        // Complete Button aligned with global primary style
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: _selectedHomeType != null
                                ? () {
                                    if (widget.isFromMyPage) {
                                      Navigator.of(context).pop();
                                    } else {
                                      Navigator.pushAndRemoveUntil(
                                        context,
                                        MaterialPageRoute(builder: (context) => const HomeScreen()),
                                        (Route<dynamic> route) => false,
                                      );
                                    }
                                  }
                                : null,
                            child: Text(widget.isFromMyPage ? Strings.of(context).save : Strings.of(context).signupComplete),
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