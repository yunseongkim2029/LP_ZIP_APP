import 'package:flutter/material.dart';
import 'package:lp_zip_app/presentation/screens/mypage/account_info_screen.dart';
import 'package:lp_zip_app/presentation/screens/mypage/privacy_policy_screen.dart';
import 'package:lp_zip_app/presentation/screens/signup/signup_screen_3.dart';
import 'package:lp_zip_app/presentation/screens/support/about_app_screen.dart';
import 'package:lp_zip_app/presentation/screens/support/customer_center_screen.dart';
import 'package:lp_zip_app/presentation/themes/app_theme.dart';
import 'package:lp_zip_app/presentation/widgets/animated_gradient_background.dart';
import 'package:lp_zip_app/presentation/widgets/glass_card.dart';
import 'package:lp_zip_app/core/localization/language_provider.dart';
import 'package:provider/provider.dart';
import 'package:lp_zip_app/core/localization/strings.dart';

class MyPageScreen extends StatefulWidget {
  const MyPageScreen({super.key});

  @override
  _MyPageScreenState createState() => _MyPageScreenState();
}

class _MyPageScreenState extends State<MyPageScreen> {
  bool _priceAlert = false;
  bool _billReminderAlert = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Use a transparent AppBar for a modern look
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent, // Transparent AppBar
        elevation: 0,
        // Use white foreground so title and icons stand out over gradient
        foregroundColor: Colors.white,
        title: Text(Strings.of(context).myPageTitle, style: const TextStyle(color: Colors.white)),
        centerTitle: true,
      ),
      // Animated metallic blue gradient background
      body: AnimatedGradientBackground(
        child: Padding(
          padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top + kToolbarHeight),
          child: ListView(
            padding: const EdgeInsets.all(16.0),
            children: [
              _buildSectionHeader(Strings.of(context).sectionAccount),
              _buildSectionCard(
                children: [
                  _buildListTile(
                    context,
                    icon: Icons.person_outline,
                    title: Strings.of(context).accountInfo,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const AccountInfoScreen(),
                        ),
                      );
                    },
                  ),
                  const Divider(height: 1),
                  _buildListTile(
                    context,
                    icon: Icons.shield_outlined,
                    title: Strings.of(context).privacyPolicy,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const PrivacyPolicyScreen(),
                        ),
                      );
                    },
                  ),
                ],
              ),
              const SizedBox(height: 24),
              _buildSectionHeader(Strings.of(context).sectionSettings),
              _buildSectionCard(
                children: [
                  _buildListTile(
                    context,
                    icon: Icons.home_work_outlined,
                    title: Strings.of(context).householdType,
                    subtitle: 'Apartment',
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const SignUpScreen3(isFromMyPage: true),
                      ),
                    ),
                  ),
                  const Divider(height: 1),
                  _buildSwitchTile(
                    context,
                    icon: Icons.notifications_none_outlined,
                    title: Strings.of(context).priceChangeAlert,
                    value: _priceAlert,
                    onChanged: (value) => setState(() => _priceAlert = value),
                  ),
                  const Divider(height: 1),
                  _buildSwitchTile(
                    context,
                    icon: Icons.receipt_long_outlined,
                    title: Strings.of(context).billReminderAlert,
                    value: _billReminderAlert,
                    onChanged: (value) => setState(() => _billReminderAlert = value),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              _buildSectionHeader(Strings.of(context).sectionSupport),
              _buildSectionCard(
                children: [
                  // Language toggle item
                  ListTile(
                    leading: const Icon(Icons.language, color: Colors.black54),
                    title: Text(Strings.of(context).language, style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: Colors.black87)),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 2.0),
                      child: Text(
                        // Show current language
                        _currentLocaleLabel(context),
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.black54),
                      ),
                    ),
                    trailing: TextButton(
                      onPressed: () async {
                        // Toggle between English and Korean
                        await context.read<LanguageProvider>().toggle();
                      },
                      child: Text(Strings.of(context).toggle),
                    ),
                  ),
                  const Divider(height: 1),
                  _buildListTile(
                    context,
                    icon: Icons.support_agent_outlined,
                    title: Strings.of(context).customerCenter,
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const CustomerCenterScreen()),
                    ),
                  ),
                  const Divider(height: 1),
                  _buildListTile(
                    context,
                    icon: Icons.info_outline,
                    title: Strings.of(context).aboutApp,
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const AboutAppScreen()),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 32),
              Center(
                child: Text(
                  Strings.of(context).versionLabel('1.0.0'),
                  // Ensure the footer label is readable over the gradient
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _currentLocaleLabel(BuildContext context) {
    final code = context.watch<LanguageProvider>().locale.languageCode;
    return code == 'ko' ? 'Korean' : 'English';
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0, left: 8.0),
      child: Text(
        title.toUpperCase(),
        style: Theme.of(context).textTheme.titleSmall?.copyWith(
              // Use near-white for strong contrast against the blue gradient background
              color: Colors.white,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.2,
              shadows: const [
                // Add subtle shadow to improve legibility over bright areas
                Shadow(color: Colors.black26, blurRadius: 6, offset: Offset(0, 2)),
              ],
            ),
      ),
    );
  }

  Widget _buildSectionCard({required List<Widget> children}) {
    // Use glassmorphism card for all sections
    return GlassCard(
      child: Column(
        children: children,
      ),
    );
  }

  Widget _buildListTile(
    BuildContext context, {
    required IconData icon,
    required String title,
    String? subtitle,
    VoidCallback? onTap,
  }) {
    final textTheme = Theme.of(context).textTheme;
    return ListTile(
      // Use darker icon color for better contrast inside the semi-transparent glass card
      leading: const Icon(Icons.circle, color: Colors.transparent),
      // Replace transparent placeholder with the actual icon to keep formatting
      // Note: We wrap icon and title in a Row to set icon color explicitly
      title: Row(
        children: [
          Icon(icon, color: Colors.black54), // Darker icon for contrast
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              title,
              // Darker title text for readability on light glass
              style: textTheme.bodyLarge?.copyWith(color: Colors.black87),
            ),
          ),
        ],
      ),
      subtitle: subtitle != null
          ? Padding(
              padding: const EdgeInsets.only(left: 40.0),
              child: Text(subtitle, style: textTheme.bodyMedium?.copyWith(color: Colors.black54)),
            )
          : null,
      trailing: onTap != null
          ? const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.black45)
          : null,
      onTap: onTap,
    );
  }

  Widget _buildSwitchTile(
    BuildContext context, {
    required IconData icon,
    required String title,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    final textTheme = Theme.of(context).textTheme;
    return SwitchListTile(
      // Use darker secondary icon for contrast inside glass card
      secondary: Icon(icon, color: Colors.black54),
      // Darker title for readability
      title: Text(title, style: textTheme.bodyLarge?.copyWith(color: Colors.black87)),
      value: value,
      onChanged: onChanged,
      activeColor: AppTheme.primaryColor,
    );
  }
} 