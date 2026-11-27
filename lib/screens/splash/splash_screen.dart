import 'dart:async';
import 'package:flutter/material.dart';
import '../../core/constants/app_assets.dart';
import '../../core/constants/app_colors.dart';
import '../../core/services/session_manager.dart';
import '../auth/auth_screen.dart';
import '../main_shell/main_navigation_screen.dart';
import '../welcome/welcome_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fadeAnimation;
  late final Animation<double> _scaleAnimation;
  Timer? _timer;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 1400));

    _fadeAnimation = CurvedAnimation(parent: _controller, curve: Curves.easeIn);

    _scaleAnimation = Tween<double>(begin: 0.82, end: 1.0).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutBack));

    _controller.forward();

    // After splash delay, navigate based on authentication state:
    // 1. If already logged in -> navigate directly to MainNavigationScreen
    // 2. If not a new user, but logged out -> navigate directly to Sign In screen (enter mobile + OTP in that screen)
    // 3. If new user -> navigate to WelcomeScreen -> mandatory Registration Form -> OTP -> MainNavigationScreen
    _timer = Timer(const Duration(milliseconds: 2400), () {
      if (!mounted) return;
      final Widget targetScreen;
      if (SessionManager.isLoggedIn) {
        targetScreen = const MainNavigationScreen();
      } else if (SessionManager.hasRegistered) {
        targetScreen = const AuthScreen(initialTabIndex: 0, isExistingUserOnly: true);
      } else {
        targetScreen = const WelcomeScreen();
      }

      Navigator.of(context).pushReplacement(
        PageRouteBuilder(
          pageBuilder: (_, animation, secondaryAnimation) => targetScreen,
          transitionsBuilder: (_, animation, _, child) {
            return FadeTransition(opacity: animation, child: child);
          },
          transitionDuration: const Duration(milliseconds: 500),
        ),
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Background Gradient (Deep Heritage Maroon)
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [context.primaryDark, context.primary, context.primaryDark], stops: const [0.0, 0.5, 1.0]),
            ),
          ),

          // Decorative Heritage Concentric Circles Watermark
          Positioned(
            top: -size.width * 0.25,
            right: -size.width * 0.25,
            child: Container(
              width: size.width * 0.9,
              height: size.width * 0.9,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: context.onPrimary.withValues(alpha: 0.04), width: 36),
              ),
            ),
          ),
          Positioned(
            bottom: -size.width * 0.35,
            left: -size.width * 0.35,
            child: Container(
              width: size.width * 1.1,
              height: size.width * 1.1,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: context.tertiary.withValues(alpha: 0.05), width: 48),
              ),
            ),
          ),

          // Center Logo and Community Identity
          Center(
            child: FadeTransition(
              opacity: _fadeAnimation,
              child: ScaleTransition(
                scale: _scaleAnimation,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Gujarati Sacred Invocation

                      // Logo Badge Container
                      Container(
                        width: 130,
                        height: 130,
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: context.card,
                          shape: BoxShape.circle,
                          border: Border.all(color: context.tertiary, width: 2.5),
                          boxShadow: [
                            BoxShadow(color: Colors.black.withValues(alpha: 0.25), blurRadius: 22, offset: const Offset(0, 8)),
                            BoxShadow(color: context.tertiary.withValues(alpha: 0.3), blurRadius: 18, spreadRadius: 2),
                          ],
                        ),
                        child: ClipOval(
                          child: Image.asset(
                            AppAssets.appLogo,
                            fit: BoxFit.contain,
                            errorBuilder: (_, _, _) => Center(child: Icon(Icons.account_balance, size: 54, color: context.primary)),
                          ),
                        ),
                      ),
                      const SizedBox(height: 28),

                      // Gujarati Community Title
                      Text(
                        'શ્રી કચ્છ લેવા પટેલ સમાજ',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900, fontFamily: 'serif', color: context.onPrimary, letterSpacing: 0.5),
                      ),
                      const SizedBox(height: 6),

                      // English Sub-Title
                      Text(
                        'SHREE KUTCH LEVA PATEL SAMAJ',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 12, fontWeight: FontWeight.w800, letterSpacing: 2.2, color: context.tertiary),
                      ),
                      const SizedBox(height: 16),

                      // Motto / Core Pillars Pill
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                        decoration: BoxDecoration(
                          color: context.onPrimary.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: context.tertiary.withValues(alpha: 0.3)),
                        ),
                        child: Text(
                          'એકતા · પ્રગતિ · સંસ્કૃતિ',
                          style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600, letterSpacing: 1.0, color: context.onPrimary.withValues(alpha: 0.95)),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
