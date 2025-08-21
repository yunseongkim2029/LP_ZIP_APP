import 'package:flutter/material.dart';
import 'package:lp_zip_app/presentation/screens/signup/signup_screen_1.dart';
import 'package:lp_zip_app/presentation/themes/app_theme.dart';
import 'package:lp_zip_app/core/localization/strings.dart';
import 'package:lp_zip_app/presentation/widgets/animated_gradient_background.dart';
import 'package:lp_zip_app/presentation/widgets/glass_card.dart';

class SignUpScreen2 extends StatefulWidget {
  const SignUpScreen2({super.key});

  @override
  State<SignUpScreen2> createState() => _SignUpScreen2State();
}

class _SignUpScreen2State extends State<SignUpScreen2> {
  // State for all checkboxes
  bool _agreedToAll = false;
  bool _termsOfService = false;
  bool _privacyPolicy = false;
  bool _ageRequirement = false;

  void _updateAllAgreed() {
    setState(() {
      if (_termsOfService && _privacyPolicy && _ageRequirement) {
        _agreedToAll = true;
      } else {
        _agreedToAll = false;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    // Use theme for styling
    final textTheme = Theme.of(context).textTheme;
    final bool canProceed = _termsOfService && _privacyPolicy && _ageRequirement;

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
                          Strings.of(context).welcome,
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
                          Strings.of(context).agreeToTermsPrompt,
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
                        const SizedBox(height: 32),
                        // "Agree to all" checkbox
                        _buildAgreementTile(
                          isAll: true,
                          title: Strings.of(context).agreeAll,
                          value: _agreedToAll,
                          onChanged: (value) {
                            setState(() {
                              _agreedToAll = value;
                              _termsOfService = value;
                              _privacyPolicy = value;
                              _ageRequirement = value;
                            });
                          },
                        ),
                        const Divider(height: 24),
                        // Individual term checkboxes
                        _buildAgreementTile(
                          title: Strings.of(context).agreeServiceTerms,
                          value: _termsOfService,
                          onChanged: (value) {
                            setState(() {
                              _termsOfService = value;
                              _updateAllAgreed();
                            });
                          },
                        ),
                        _buildAgreementTile(
                          title: Strings.of(context).agreePrivacyPolicy,
                          value: _privacyPolicy,
                          onChanged: (value) {
                            setState(() {
                              _privacyPolicy = value;
                              _updateAllAgreed();
                            });
                          },
                        ),
                        _buildAgreementTile(
                          title: Strings.of(context).confirmAge14,
                          value: _ageRequirement,
                          onChanged: (value) {
                            setState(() {
                              _ageRequirement = value;
                              _updateAllAgreed();
                            });
                          },
                        ),
                        const SizedBox(height: 32),
                        // Next Button
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            // Button style is handled by the global theme
                            onPressed: canProceed
                                ? () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) => const SignUpScreen1()),
                                    );
                                  }
                                : null, // Disabled if not all agreed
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

  // Helper widget for a consistent checkbox tile design
  Widget _buildAgreementTile({
    required String title,
    required bool value,
    required Function(bool) onChanged,
    bool isAll = false,
  }) {
    return CheckboxListTile(
      title: Text(
        title,
        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
          fontWeight: isAll ? FontWeight.bold : FontWeight.normal,
        ),
      ),
      value: value,
      onChanged: (val) => onChanged(val ?? false),
      controlAffinity: ListTileControlAffinity.leading, // Checkbox on the left
      contentPadding: EdgeInsets.zero,
      activeColor: AppTheme.primaryColor,
    );
  }
} 