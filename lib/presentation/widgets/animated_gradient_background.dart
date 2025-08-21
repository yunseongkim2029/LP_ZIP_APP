import 'package:flutter/material.dart';
import 'package:lp_zip_app/presentation/themes/app_theme.dart';

/// A reusable widget for an animated metallic blue gradient background.
/// Place your page content as the [child].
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