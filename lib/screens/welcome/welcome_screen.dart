import 'dart:async';
import 'package:flutter/material.dart';
import '../../core/constants/app_assets.dart';
import '../../core/constants/app_colors.dart';
import '../../core/routes/app_routes.dart';
import '../../core/services/session_manager.dart';

class OnboardingSlide {
  final String tag;
  final String title;
  final String highlightWord;
  final String description;
  final String imageUrl;
  final IconData icon;
  final List<String> chips;

  const OnboardingSlide({required this.tag, required this.title, required this.highlightWord, required this.description, required this.imageUrl, required this.icon, required this.chips});
}

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  int _currentPage = 0;
  late final PageController _pageController;
  Timer? _autoSlideTimer;

  static const List<OnboardingSlide> _slides = [
    // Slide 1: Global Community
    OnboardingSlide(
      tag: 'SERVING SINCE 1965',
      title: 'One Global Samaj.\n',
      highlightWord: 'One digital home.',
      description: 'Connecting over 12,000+ Kutchi Leva Patel families across Bhuj, East Africa, UK, USA, Australia, and the Gulf.',
      imageUrl: 'https://images.unsplash.com/photo-1609234656388-0ff363383899?auto=format&fit=crop&w=1200&q=80',
      icon: Icons.account_balance_rounded,
      chips: ['24 Chovisi Mandals', '6 Global Chapters', '12,000+ Families'],
    ),

    // Slide 2: News, Events & Sandesh
    OnboardingSlide(
      tag: 'COMMUNITY & NEWS',
      title: 'Stay Connected.\n',
      highlightWord: 'Never miss a moment.',
      description: 'Instant daily updates, cultural festival announcements, death/besna notices, and reading the monthly Sandesh magazine on your phone.',
      imageUrl: 'https://images.unsplash.com/photo-1511578314322-379afb476865?auto=format&fit=crop&w=1200&q=80',
      icon: Icons.campaign_rounded,
      chips: ['Daily Updates', 'Event Calendar', 'Monthly Sandesh'],
    ),

    // Slide 3: Business Directory & Opportunities
    OnboardingSlide(
      tag: 'BUSINESS & CAREERS',
      title: 'Grow Your Business.\n',
      highlightWord: 'Empower our youth.',
      description: 'Showcase your enterprise in the verified Samaj Business Directory and discover exclusive career opportunities posted by community leaders.',
      imageUrl: 'https://images.unsplash.com/photo-1486406146926-c627a92ad1ab?auto=format&fit=crop&w=1200&q=80',
      icon: Icons.storefront_rounded,
      chips: ['500+ Businesses', 'Verified Profiles', 'Samaj Job Board'],
    ),

    // Slide 4: Education, Medical & Seva
    OnboardingSlide(
      tag: 'EDUCATION & SEVA TRUST',
      title: 'Rooted in Seva.\n',
      highlightWord: 'Driven by education.',
      description: 'Supporting girls\' education at Kanya Sanskardham, student hostels, and modern healthcare at K.K. Patel Super Specialty Hospital.',
      imageUrl: 'https://images.unsplash.com/photo-1523240795612-9a054b0db644?auto=format&fit=crop&w=1200&q=80',
      icon: Icons.volunteer_activism_rounded,
      chips: ['Education Trust', 'Medical Healthcare', 'Youth Wing'],
    ),
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController();

    // If the user is already authenticated, immediately skip to Home screen
    if (SessionManager.isLoggedIn) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          Navigator.pushReplacementNamed(context, AppRoutes.home);
        }
      });
    } else {
      _startAutoSlideTimer();
    }
  }

  void _startAutoSlideTimer() {
    _autoSlideTimer?.cancel();
    _autoSlideTimer = Timer.periodic(const Duration(seconds: 5), (_) {
      if (!mounted) return;
      if (_pageController.hasClients) {
        final nextPage = (_currentPage + 1) % _slides.length;
        _pageController.animateToPage(nextPage, duration: const Duration(milliseconds: 600), curve: Curves.easeInOutCubic);
      }
    });
  }

  @override
  void dispose() {
    _autoSlideTimer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final currentSlide = _slides[_currentPage];

    return Scaffold(
      backgroundColor: context.bg,
      body: Column(
        children: [
          // ==================== 1. SCROLLABLE AREA: BIG CAROUSEL + DETAILS ====================
          Expanded(
            child: SingleChildScrollView(
              physics: const ClampingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // BIG HERO CAROUSEL (Dominates upper screen)
                  _buildBigHeroCarousel(context, size),

                  // LOWER CONTENT (Dots, Description, Feature Chips)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(22, 16, 22, 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Animated Page Indicator Dots
                        _buildPageIndicators(context),
                        const SizedBox(height: 14),

                        // Dynamic Slide Description
                        AnimatedSwitcher(
                          duration: const Duration(milliseconds: 300),
                          child: Text(
                            currentSlide.description,
                            key: ValueKey<int>(_currentPage),
                            style: TextStyle(fontSize: 14, height: 1.5, color: context.textSecondary, fontWeight: FontWeight.w500),
                          ),
                        ),
                        const SizedBox(height: 14),

                        // Feature Highlight Chips
                        AnimatedSwitcher(
                          duration: const Duration(milliseconds: 300),
                          child: Wrap(
                            key: ValueKey<String>('chips_$_currentPage'),
                            spacing: 8,
                            runSpacing: 8,
                            children: currentSlide.chips.map((chip) {
                              return Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                                decoration: BoxDecoration(
                                  color: context.accentYellowBg,
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(color: context.tertiary.withValues(alpha: 0.3)),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(Icons.check_circle_rounded, size: 13, color: context.primary),
                                    const SizedBox(width: 5),
                                    Text(
                                      chip,
                                      style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold, color: context.primary),
                                    ),
                                  ],
                                ),
                              );
                            }).toList(),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ==================== 2. FIXED AT BOTTOM: GET STARTED BUTTON ====================
          _buildFixedBottomBar(context),
        ],
      ),
    );
  }

  // ==================== BIG HERO CAROUSEL WIDGET ====================
  Widget _buildBigHeroCarousel(BuildContext context, Size size) {
    // BIG Carousel: takes 60% to 64% of screen height
    final heroHeight = size.height > 800 ? size.height * 0.60 : (size.height > 700 ? size.height * 0.56 : size.height * 0.52);

    return SizedBox(
      height: heroHeight,
      width: double.infinity,
      child: Stack(
        children: [
          // 1. Background PageView Slider
          Positioned.fill(
            child: PageView.builder(
              controller: _pageController,
              onPageChanged: (index) {
                setState(() {
                  _currentPage = index;
                });
                _startAutoSlideTimer();
              },
              itemCount: _slides.length,
              itemBuilder: (context, index) {
                final slide = _slides[index];
                return _buildSlideHeroItem(context, slide);
              },
            ),
          ),

          // 2. Subtle Top Gradient Scrim for AppBar Contrast
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: 110,
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.black.withValues(alpha: 0.6), Colors.black.withValues(alpha: 0.25), Colors.transparent],
                ),
              ),
            ),
          ),

          // 3. Top AppBar Row: Logo + SKLPS on Left, Skip on Right
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: SafeArea(
              bottom: false,
              child: Container(
                height: 56, // Standard AppBar height
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Left: Logo + SKLPS Title (AppBar style)
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 38,
                          height: 38,
                          padding: const EdgeInsets.all(2),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            border: Border.all(color: context.tertiary, width: 1.2),
                            boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.18), blurRadius: 6, offset: const Offset(0, 2))],
                          ),
                          child: ClipOval(
                            child: Image.asset(
                              AppAssets.appLogo,
                              fit: BoxFit.contain,
                              errorBuilder: (_, _, _) => Center(
                                child: Text(
                                  'S',
                                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: context.primary, fontFamily: 'serif'),
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Text(
                          'SKLPS',
                          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: context.onPrimary, letterSpacing: 0.8),
                        ),
                      ],
                    ),

                    // Right: Top Sign In Button (For existing members)
                    if (_currentPage < _slides.length - 1)
                      GestureDetector(
                        onTap: () {
                          // Skip navigates directly to mandatory Registration Form
                          Navigator.pushReplacementNamed(context, AppRoutes.auth);
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.18),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: Colors.white.withValues(alpha: 0.32)),
                            boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 6, offset: const Offset(0, 2))],
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'Skip',
                                style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: context.onPrimary, letterSpacing: 0.3),
                              ),
                              const SizedBox(width: 4),
                              Icon(Icons.arrow_forward_ios_rounded, size: 11, color: context.onPrimary),
                            ],
                          ),
                        ),
                      )
                    else
                      const SizedBox.shrink(),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Slide Hero Background & Dynamic Headline
  Widget _buildSlideHeroItem(BuildContext context, OnboardingSlide slide) {
    return Container(
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.only(bottomLeft: Radius.circular(32), bottomRight: Radius.circular(32)),
      ),
      child: ClipRRect(
        borderRadius: const BorderRadius.only(bottomLeft: Radius.circular(32), bottomRight: Radius.circular(32)),
        child: Stack(
          fit: StackFit.expand,
          children: [
            // Slide Background Image
            Image.network(
              slide.imageUrl,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) {
                return Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [context.primary, context.primaryDark]),
                  ),
                );
              },
            ),

            // Deep Maroon Heritage Gradient Scrim
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.black.withValues(alpha: 0.45), context.primaryDark.withValues(alpha: 0.35), context.primaryDark.withValues(alpha: 0.85), context.primaryDark.withValues(alpha: 0.98)],
                  stops: const [0.0, 0.35, 0.72, 1.0],
                ),
              ),
            ),

            // Slide Bottom Content
            Positioned(
              left: 20,
              right: 20,
              bottom: 24,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Slide Tag Badge
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: context.tertiary,
                      borderRadius: BorderRadius.circular(8),
                      boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.15), blurRadius: 4, offset: const Offset(0, 2))],
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(slide.icon, size: 13, color: context.textPrimary),
                        const SizedBox(width: 6),
                        Text(
                          slide.tag,
                          style: TextStyle(fontSize: 10, fontWeight: FontWeight.w800, color: context.textPrimary, letterSpacing: 0.8),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Punchy Headline
                  RichText(
                    text: TextSpan(
                      style: TextStyle(fontSize: 27, fontWeight: FontWeight.bold, color: context.onPrimary, height: 1.22),
                      children: [
                        TextSpan(text: slide.title),
                        TextSpan(
                          text: slide.highlightWord,
                          style: TextStyle(color: context.tertiary, fontStyle: FontStyle.italic, fontFamily: 'serif'),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ==================== ANIMATED PAGE INDICATORS ====================
  Widget _buildPageIndicators(BuildContext context) {
    return Row(
      children: List.generate(_slides.length, (index) {
        final isActive = _currentPage == index;
        return GestureDetector(
          onTap: () {
            _pageController.animateToPage(index, duration: const Duration(milliseconds: 400), curve: Curves.easeInOut);
          },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 280),
            margin: const EdgeInsets.only(right: 6),
            height: 7,
            width: isActive ? 28 : 8,
            decoration: BoxDecoration(color: isActive ? context.primary : context.border, borderRadius: BorderRadius.circular(4)),
          ),
        );
      }),
    );
  }

  // ==================== FIXED AT BOTTOM: GET STARTED BUTTON BAR ====================
  Widget _buildFixedBottomBar(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 10, 20, 16),
      decoration: BoxDecoration(
        color: context.bg,
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 8, offset: const Offset(0, -3))],
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                boxShadow: [BoxShadow(color: context.primary.withValues(alpha: 0.38), blurRadius: 18, offset: const Offset(0, 7))],
              ),
              child: ElevatedButton(
                onPressed: () {
                  // Direct to Mandatory Registration Form Screen for new user flow
                  Navigator.pushReplacementNamed(context, AppRoutes.auth);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: context.primary,
                  foregroundColor: context.onPrimary,
                  minimumSize: const Size.fromHeight(46),
                  elevation: 0,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text('Get Started', style: TextStyle(fontSize: 16.5, fontWeight: FontWeight.bold, letterSpacing: 0.4)),
                    const SizedBox(width: 12),
                    Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(color: context.onPrimary.withValues(alpha: 0.22), shape: BoxShape.circle),
                      child: Icon(Icons.arrow_forward_rounded, size: 16, color: context.onPrimary),
                    ),
                  ],
                ),
              ),
            ),
            // const SizedBox(height: 12),
            // // Existing member sign-in link
            // Row(
            //   mainAxisAlignment: MainAxisAlignment.center,
            //   children: [
            //     Text('Already a registered member? ', style: TextStyle(fontSize: 13.5, color: context.textSecondary)),
            //     GestureDetector(
            //       onTap: () {
            //         Navigator.pushNamed(context, AppRoutes.auth, arguments: 0);
            //       },
            //       child: Text(
            //         'Sign In',
            //         style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.bold, color: context.primary),
            //       ),
            //     ),
            //   ],
            // ),
          ],
        ),
      ),
    );
  }
}
