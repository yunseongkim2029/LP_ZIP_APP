import 'package:flutter/material.dart';
import 'package:lp_zip_app/presentation/screens/address/register_address_screen.dart';
import 'package:lp_zip_app/presentation/screens/history/price_history_screen.dart';
import 'package:lp_zip_app/presentation/screens/history/surge_history_screen.dart';
import 'package:lp_zip_app/presentation/screens/home/map_screen.dart';
import 'package:lp_zip_app/presentation/screens/mypage/my_page_screen.dart';
import 'package:lp_zip_app/presentation/screens/upload/bill_upload_screen.dart';
import 'package:lp_zip_app/presentation/themes/app_theme.dart';
import 'package:lp_zip_app/core/localization/strings.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 1; // Default to Map screen

  static final List<Widget> _widgetOptions = <Widget>[
    const HomeDashboard(), // The dashboard from before
    const MapScreen(),
    const MyPageScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: _widgetOptions,
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.map_outlined),
            activeIcon: Icon(Icons.map),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: '',
          ),
        ],
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
      ),
    );
  }
}

// Previous dashboard widget, now for the 'Home' tab
class HomeDashboard extends StatelessWidget {
  const HomeDashboard({super.key});

  // This flag simulates if the user has registered an address.
  // In a real app, this would come from a user state management solution.
  final bool _isAddressRegistered = true;

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    return Scaffold(
      // Animated metallic blue gradient background
      body: AnimatedGradientBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  _buildTopRankProvider(context),
                  const SizedBox(height: 16),
                  _buildBillUploadCard(context),
                  const SizedBox(height: 16),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: _buildNearbyPricesCard(context)),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          children: [
                            _isAddressRegistered
                                ? _buildRegisteredAddressCard(context)
                                : _buildActionCard(
                                    context,
                                    '집 주소 등록하기',
                                    Icons.home_work_outlined,
                                    () => Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => const RegisterAddressScreen(),
                                      ),
                                    ),
                                  ),
                            const SizedBox(height: 16),
                            _buildActionCard(
                              context,
                              '급등 내역',
                              Icons.show_chart_outlined,
                              () => Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => _isAddressRegistered
                                      ? const PriceHistoryScreen()
                                      : const SurgeHistoryScreen(),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTopRankProvider(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return GlassCard(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
        child: Row(
          children: [
            // Add a glowing effect to the rank number
            Text('1', style: textTheme.titleLarge?.copyWith(shadows: [
              Shadow(color: AppTheme.metallicBlueEnd.withOpacity(0.5), blurRadius: 8, offset: Offset(0, 2)),
            ])),
            const SizedBox(width: 12),
            // Glassy avatar
            GlassCircleAvatar(
              radius: 14,
              child: Icon(Icons.local_gas_station_outlined, size: 16, color: AppTheme.secondaryTextColor),
            ),
            const SizedBox(width: 12),
            // Improve contrast in the glass card
            Text('LPG 회사', style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold, color: Colors.black87)),
            const Spacer(),
            Text('₩1,234', style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold, color: Colors.black87)),
          ],
        ),
      ),
    );
  }

  Widget _buildBillUploadCard(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return GlassCard(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    Strings.of(context).registerBillCta,
                    // Increase contrast on light glass card
                    style: textTheme.titleLarge?.copyWith(height: 1.4, color: Colors.black87),
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    // Navigate to the bill upload screen when pressed
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const BillUploadScreen(),
                        ),
                      );
                    },
                    style: AppTheme.primaryButtonStyle,
                    child: Text(Strings.of(context).register),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 16),
            Icon(Icons.receipt_long_outlined, size: 50, color: AppTheme.primaryColor),
          ],
        ),
      ),
    );
  }

  Widget _buildNearbyPricesCard(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return GlassCard(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              Strings.of(context).nearLpgPrices,
              style: textTheme.titleLarge?.copyWith(color: Colors.black87),
            ),
            const SizedBox(height: 24),
            _buildPriceRow(context, '1', Strings.of(context).myHome, Strings.of(context).lpgCompany, '₩1,234'),
            const SizedBox(height: 20),
            _buildPriceRow(context, '2', '이웃집', Strings.of(context).lpgCompany, '₩1,250'),
            const SizedBox(height: 20),
            _buildPriceRow(context, '3', '근처 아파트', Strings.of(context).lpgCompany, '₩1,280'),
          ],
        ),
      ),
    );
  }

  Widget _buildPriceRow(BuildContext context, String rank, String name, String company, String price) {
    final textTheme = Theme.of(context).textTheme;
    return Row(
      children: [
        Text(rank, style: textTheme.titleMedium?.copyWith(color: Colors.black54)),
        const SizedBox(width: 16),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(name, style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold, color: Colors.black87)),
            const SizedBox(height: 4),
            Text(company, style: textTheme.bodyMedium?.copyWith(color: Colors.black54)),
          ],
        ),
        const Spacer(),
        Text(price, style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold, color: Colors.black87)),
      ],
    );
  }

  Widget _buildRegisteredAddressCard(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return GlassCard(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('우리집', style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold, color: Colors.black87)),
            const SizedBox(height: 4),
            Text('LPG 회사', style: textTheme.bodyMedium?.copyWith(color: Colors.black54)),
            const SizedBox(height: 16),
            Text('₩1,234', style: textTheme.displayLarge?.copyWith(color: AppTheme.primaryColor, fontSize: 28)),
          ],
        ),
      ),
    );
  }

  Widget _buildActionCard(BuildContext context, String title, IconData icon, VoidCallback onTap) {
    final textTheme = Theme.of(context).textTheme;
    return GlassCard(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, size: 28, color: AppTheme.primaryColor),
              const SizedBox(height: 12),
              Text(title, style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
            ],
          ),
        ),
      ),
    );
  }
}

// Animated metallic blue gradient background widget
class AnimatedGradientBackground extends StatefulWidget {
  final Widget child;
  const AnimatedGradientBackground({required this.child, super.key});

  @override
  State<AnimatedGradientBackground> createState() => _AnimatedGradientBackgroundState();
}

class _AnimatedGradientBackgroundState extends State<AnimatedGradientBackground> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final t = _controller.value;
        return Container(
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
          child: widget.child,
        );
      },
    );
  }
}

// Glassmorphism card widget
class GlassCard extends StatelessWidget {
  final Widget child;
  const GlassCard({required this.child, super.key});

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    return Container(
      decoration: BoxDecoration(
        color: brightness == Brightness.dark
            ? Colors.white.withOpacity(0.08)
            : Colors.white.withOpacity(0.35),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.10),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
        border: Border.all(
          color: Colors.white.withOpacity(0.18),
          width: 1.2,
        ),
      ),
      margin: const EdgeInsets.only(bottom: 8),
      child: child,
    );
  }
}

// Glassmorphism circle avatar for icons
class GlassCircleAvatar extends StatelessWidget {
  final double radius;
  final Widget child;
  const GlassCircleAvatar({required this.radius, required this.child, super.key});

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    return Container(
      width: radius * 2,
      height: radius * 2,
      decoration: BoxDecoration(
        color: brightness == Brightness.dark
            ? Colors.white.withOpacity(0.10)
            : Colors.white.withOpacity(0.40),
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.10),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
        border: Border.all(
          color: Colors.white.withOpacity(0.18),
          width: 1.2,
        ),
      ),
      child: Center(child: child),
    );
  }
} 