import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/constants/app_colors.dart';
import '../../core/routes/app_routes.dart';
import '../../core/services/session_manager.dart';

class AuthScreen extends StatefulWidget {
  final int initialTabIndex;
  final bool isExistingUserOnly;

  const AuthScreen({super.key, this.initialTabIndex = 0, this.isExistingUserOnly = false});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  // 0: Sign In, 1: Sign Up
  late int _selectedTab;

  // In-Screen Step: 0 for Phone Number input, 1 for In-Screen OTP verification
  int _currentStep = 0;

  final _phoneController = TextEditingController(text: '98250 43145');
  final _nameController = TextEditingController(text: 'Rohan Patel');
  final _formKey = GlobalKey<FormState>();

  // 6-digit OTP controllers and focus nodes
  final List<TextEditingController> _otpControllers = List.generate(6, (_) => TextEditingController());
  final List<FocusNode> _focusNodes = List.generate(6, (_) => FocusNode());

  Timer? _countdownTimer;
  int _secondsRemaining = 30;
  bool _canResend = false;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _selectedTab = widget.initialTabIndex;

    // Pre-fill initial mock OTP digits for immediate visual fidelity & testing
    _otpControllers[0].text = '4';
    _otpControllers[1].text = '8';
    _otpControllers[2].text = '2';
    _otpControllers[3].text = '9';
    _otpControllers[4].text = '1';
    _otpControllers[5].text = '0';
  }

  void _startCountdown() {
    setState(() {
      _secondsRemaining = 30;
      _canResend = false;
    });
    _countdownTimer?.cancel();
    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) return;
      if (_secondsRemaining > 0) {
        setState(() {
          _secondsRemaining--;
        });
      } else {
        setState(() {
          _canResend = true;
        });
        timer.cancel();
      }
    });
  }

  @override
  void dispose() {
    _countdownTimer?.cancel();
    _phoneController.dispose();
    _nameController.dispose();
    for (final c in _otpControllers) {
      c.dispose();
    }
    for (final f in _focusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  // Action: Send OTP (Transitions to in-screen OTP step)
  void _handleSendOtp() {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isLoading = true;
      });

      // Quick simulated network response
      Future.delayed(const Duration(milliseconds: 400), () {
        if (!mounted) return;
        setState(() {
          _isLoading = false;
          _currentStep = 1; // Reveal in-screen OTP
        });
        _startCountdown();
      });
    }
  }

  // Action: Verify OTP & Navigate
  Future<void> _handleVerifyOtp() async {
    final enteredOtp = _otpControllers.map((c) => c.text).join();
    if (enteredOtp.length < 6) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: const Text('Please enter the complete 6-digit verification code.'), backgroundColor: context.primary, behavior: SnackBarBehavior.floating));
      return;
    }

    setState(() {
      _isLoading = true;
    });

    final mobile = '+91 ${_phoneController.text.trim()}';
    final name = _nameController.text.trim().isNotEmpty ? _nameController.text.trim() : 'Rohan Patel';

    // Save session in SessionManager
    await SessionManager.saveLogin(mobile: mobile, name: name);

    if (!mounted) return;
    setState(() {
      _isLoading = false;
    });

    if (_selectedTab == 0) {
      // Sign In Flow: Existing Member goes directly to Main Shell Home
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Welcome back, $name!'), backgroundColor: context.primary, behavior: SnackBarBehavior.floating, duration: const Duration(seconds: 2)));
      Navigator.pushNamedAndRemoveUntil(context, AppRoutes.home, (route) => false);
    } else {
      // Sign Up Flow: New user is directed to the Registration Form (which they can also skip!)
      Navigator.pushReplacementNamed(context, AppRoutes.registrationForm);
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: context.bg,
      body: SingleChildScrollView(
        physics: const ClampingScrollPhysics(),
        child: Column(
          children: [
            // ==================== 1. CURVED TOP HERO IMAGE ====================
            _buildTopHero(context, size),

            // ==================== 2. TWO TABS & IN-SCREEN AUTH FORM ====================
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 36),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Show Segmented Tabs only if not restricted to existing user Sign In
                  if (!widget.isExistingUserOnly) ...[
                    _buildSegmentedTabs(context),
                    const SizedBox(height: 22),
                  ] else ...[
                    Text(
                      'Sign In / લોગ-ઇન',
                      style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: context.textPrimary, fontFamily: 'serif'),
                    ),
                    const SizedBox(height: 4),
                    Text('Enter your registered 10-digit mobile number to receive OTP', style: TextStyle(fontSize: 13, color: context.textSecondary)),
                    const SizedBox(height: 20),
                  ],

                  // Animated Container for Step 0 (Phone Input) vs Step 1 (In-Screen OTP)
                  AnimatedSwitcher(duration: const Duration(milliseconds: 320), child: _currentStep == 0 ? _buildPhoneInputStep(context) : _buildOtpVerificationStep(context)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ==================== 1. CURVED TOP HERO IMAGE ====================
  Widget _buildTopHero(BuildContext context, Size size) {
    final heroHeight = size.height * 0.32;

    return Container(
      height: heroHeight,
      width: double.infinity,
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.only(bottomLeft: Radius.circular(28), bottomRight: Radius.circular(28)),
      ),
      child: ClipRRect(
        borderRadius: const BorderRadius.only(bottomLeft: Radius.circular(28), bottomRight: Radius.circular(28)),
        child: Stack(
          fit: StackFit.expand,
          children: [
            // Background Heritage Photo
            Image.network(
              'https://images.unsplash.com/photo-1609234656388-0ff363383899?auto=format&fit=crop&w=1200&q=80',
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(color: context.primary),
            ),

            // Deep Maroon Gradient Scrim
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.black.withValues(alpha: 0.35), context.primaryDark.withValues(alpha: 0.45), context.primaryDark.withValues(alpha: 0.95)],
                  stops: const [0.0, 0.45, 1.0],
                ),
              ),
            ),

            // Top Bar & Hero Copy
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 10, 16, 20),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Top Bar: Back Button, Centered Title
                    // Row(
                    //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    //   children: [
                    // GestureDetector(
                    //   onTap: () {
                    //     if (Navigator.canPop(context)) {
                    //       Navigator.pop(context);
                    //     } else {
                    //       Navigator.pushReplacementNamed(context, AppRoutes.welcome);
                    //     }
                    //   },
                    //   child: Container(
                    //     width: 40,
                    //     height: 40,
                    //     decoration: BoxDecoration(
                    //       color: Colors.white.withValues(alpha: 0.18),
                    //       shape: BoxShape.circle,
                    //     ),
                    //     child: Icon(
                    //       Icons.arrow_back,
                    //       color: context.onPrimary,
                    //       size: 20,
                    //     ),
                    //   ),
                    // ),
                    //     Row(
                    //       mainAxisSize: MainAxisSize.min,
                    //       children: [
                    //         Container(
                    //           width: 30,
                    //           height: 30,
                    //           padding: const EdgeInsets.all(2),
                    //           decoration: BoxDecoration(
                    //             color: Colors.white,
                    //             shape: BoxShape.circle,
                    //             border: Border.all(color: context.tertiary, width: 1.2),
                    //             boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.15), blurRadius: 4, offset: const Offset(0, 1))],
                    //           ),
                    //           child: ClipOval(child: Image.asset(AppAssets.appLogo, fit: BoxFit.contain)),
                    //         ),
                    //         const SizedBox(width: 8),
                    //         Text(
                    //           'SKLPS Samaj',
                    //           style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: context.onPrimary, fontFamily: 'serif'),
                    //         ),
                    //       ],
                    //     ),
                    //     const SizedBox(width: 40),
                    //   ],
                    // ),

                    // Bottom Copy
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                          decoration: BoxDecoration(color: context.tertiary, borderRadius: BorderRadius.circular(6)),
                          child: Text(
                            'COMMUNITY PORTAL',
                            style: TextStyle(fontSize: 9.5, fontWeight: FontWeight.w800, color: context.textPrimary, letterSpacing: 0.8),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          _selectedTab == 0 ? 'Sign In to Your Account' : 'Create a New Account',
                          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: context.onPrimary, fontFamily: 'serif'),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          _selectedTab == 0 ? 'Enter your registered mobile to access services' : 'Join 12,000+ verified Samaj families worldwide',
                          style: TextStyle(fontSize: 12.5, color: context.onPrimary.withValues(alpha: 0.85)),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ==================== 2. TWO SEGMENTED TABS ====================
  Widget _buildSegmentedTabs(BuildContext context) {
    return Container(
      height: 48,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: context.card,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: context.border),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 6, offset: const Offset(0, 2))],
      ),
      child: Row(
        children: [
          // Sign In Tab
          Expanded(
            child: GestureDetector(
              onTap: () {
                setState(() {
                  _selectedTab = 0;
                  _currentStep = 0; // Reset to phone input on tab switch
                });
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 240),
                decoration: BoxDecoration(color: _selectedTab == 0 ? context.primary : Colors.transparent, borderRadius: BorderRadius.circular(12)),
                child: Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.login_rounded, size: 16, color: _selectedTab == 0 ? context.onPrimary : context.textSecondary),
                      const SizedBox(width: 6),
                      Text(
                        'Sign In',
                        style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: _selectedTab == 0 ? context.onPrimary : context.textSecondary),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // Sign Up Tab
          Expanded(
            child: GestureDetector(
              onTap: () {
                setState(() {
                  _selectedTab = 1;
                  _currentStep = 0; // Reset to phone input on tab switch
                });
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 240),
                decoration: BoxDecoration(color: _selectedTab == 1 ? context.primary : Colors.transparent, borderRadius: BorderRadius.circular(12)),
                child: Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.person_add_alt_1_rounded, size: 16, color: _selectedTab == 1 ? context.onPrimary : context.textSecondary),
                      const SizedBox(width: 6),
                      Text(
                        'Sign Up',
                        style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: _selectedTab == 1 ? context.onPrimary : context.textSecondary),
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

  // ==================== STEP 0: PHONE & DETAILS INPUT ====================
  Widget _buildPhoneInputStep(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        key: const ValueKey<int>(0),
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Sign Up Only: Full Name Field
          if (_selectedTab == 1) ...[
            Text(
              'Full Name',
              style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: context.textPrimary),
            ),
            const SizedBox(height: 6),
            TextFormField(
              controller: _nameController,
              textCapitalization: TextCapitalization.words,
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: context.textPrimary),
              decoration: InputDecoration(
                hintText: 'Enter your full name (e.g. Rohan Patel)',
                hintStyle: TextStyle(fontSize: 13.5, color: context.textHint),
                prefixIcon: Icon(Icons.person_outline_rounded, color: context.primary, size: 20),
                fillColor: context.inputBg,
                filled: true,
                contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide(color: context.border),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide(color: context.border),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide(color: context.primary, width: 1.5),
                ),
              ),
              validator: (val) {
                if (_selectedTab == 1 && (val == null || val.trim().isEmpty)) {
                  return 'Please enter your full name';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
          ],

          // Mobile Number Header
          Text(
            'Mobile Number',
            style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: context.textPrimary),
          ),
          const SizedBox(height: 6),

          // Phone Field with +91 Country Code
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                decoration: BoxDecoration(
                  color: context.inputBg,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: context.border),
                ),
                child: Row(
                  children: [
                    const Text('🇮🇳', style: TextStyle(fontSize: 16)),
                    const SizedBox(width: 4),
                    Text(
                      '+91',
                      style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.bold, color: context.textPrimary),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: TextFormField(
                  controller: _phoneController,
                  keyboardType: TextInputType.phone,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(10)],
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: context.textPrimary, letterSpacing: 1.1),
                  decoration: InputDecoration(
                    hintText: '10-digit mobile number',
                    hintStyle: TextStyle(fontSize: 14, color: context.textHint, letterSpacing: 0, fontWeight: FontWeight.normal),
                    fillColor: context.inputBg,
                    filled: true,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide(color: context.border),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide(color: context.border),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide(color: context.primary, width: 1.5),
                    ),
                  ),
                  validator: (val) {
                    if (val == null || val.trim().isEmpty) {
                      return 'Enter your mobile number';
                    }
                    if (val.trim().length < 10) {
                      return 'Enter a valid 10-digit number';
                    }
                    return null;
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),

          Text('We will send a 6-digit verification OTP via SMS to this number.', style: TextStyle(fontSize: 12, color: context.textSecondary)),
          const SizedBox(height: 24),

          // Action Button: Send Verification OTP
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              boxShadow: [BoxShadow(color: context.primary.withValues(alpha: 0.35), blurRadius: 16, offset: const Offset(0, 6))],
            ),
            child: ElevatedButton(
              onPressed: _isLoading ? null : _handleSendOtp,
              style: ElevatedButton.styleFrom(
                backgroundColor: context.primary,
                foregroundColor: context.onPrimary,
                minimumSize: const Size.fromHeight(54),
                elevation: 0,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              ),
              child: _isLoading
                  ? const SizedBox(width: 22, height: 22, child: CircularProgressIndicator(strokeWidth: 2.2, color: Colors.white))
                  : Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Text('Send Verification OTP', style: TextStyle(fontSize: 15.5, fontWeight: FontWeight.bold, letterSpacing: 0.3)),
                        SizedBox(width: 8),
                        Icon(Icons.arrow_forward_rounded, size: 18),
                      ],
                    ),
            ),
          ),
          const SizedBox(height: 20),
          Center(
            child: GestureDetector(
              onTap: () {
                Navigator.pushNamed(context, AppRoutes.registrationForm);
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: RichText(
                  text: TextSpan(
                    style: TextStyle(fontSize: 13.5, color: context.textSecondary),
                    children: [
                      const TextSpan(text: 'New to SKLPS Samaj? '),
                      TextSpan(
                        text: 'Register Here',
                        style: TextStyle(fontWeight: FontWeight.bold, color: context.primary, decoration: TextDecoration.underline),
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

  // ==================== STEP 1: IN-SCREEN OTP VERIFICATION ====================
  Widget _buildOtpVerificationStep(BuildContext context) {
    return Column(
      key: const ValueKey<int>(1),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Compact Phone Summary Card with "Change" button
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: context.accentYellowBg,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: context.tertiary.withValues(alpha: 0.35)),
          ),
          child: Row(
            children: [
              Icon(Icons.phone_android_rounded, size: 20, color: context.primary),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('OTP sent to mobile', style: TextStyle(fontSize: 11, color: context.textSecondary)),
                    Text(
                      '+91 ${_phoneController.text.trim()}',
                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: context.primary),
                    ),
                  ],
                ),
              ),
              TextButton(
                onPressed: () {
                  setState(() {
                    _currentStep = 0; // Change number
                  });
                },
                style: TextButton.styleFrom(
                  foregroundColor: context.primary,
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: const Text('Change', style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),

        // 6-digit OTP Box Inputs
        Text(
          'Enter 6-Digit Verification Code',
          style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: context.textPrimary),
        ),
        const SizedBox(height: 10),

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(6, (index) {
            return SizedBox(
              width: 46,
              height: 52,
              child: TextFormField(
                controller: _otpControllers[index],
                focusNode: _focusNodes[index],
                keyboardType: TextInputType.number,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: context.primary),
                inputFormatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(1)],
                decoration: InputDecoration(
                  fillColor: context.inputBg,
                  filled: true,
                  contentPadding: EdgeInsets.zero,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: context.border),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: _otpControllers[index].text.isNotEmpty ? context.primary.withValues(alpha: 0.5) : context.border),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: context.primary, width: 2),
                  ),
                ),
                onChanged: (val) {
                  if (val.isNotEmpty && index < 5) {
                    _focusNodes[index + 1].requestFocus();
                  } else if (val.isEmpty && index > 0) {
                    _focusNodes[index - 1].requestFocus();
                  }
                },
              ),
            );
          }),
        ),
        const SizedBox(height: 14),

        // Resend Timer Row
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              _canResend ? "Didn't receive code?" : 'Resend code in 00:${_secondsRemaining.toString().padLeft(2, '0')}',
              style: TextStyle(fontSize: 12.5, color: context.textSecondary, fontWeight: FontWeight.w500),
            ),
            if (_canResend)
              TextButton(
                onPressed: _startCountdown,
                style: TextButton.styleFrom(foregroundColor: context.primary, padding: EdgeInsets.zero, minimumSize: Size.zero, tapTargetSize: MaterialTapTargetSize.shrinkWrap),
                child: const Text('Resend OTP', style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
              ),
          ],
        ),
        const SizedBox(height: 24),

        // Action Button: Verify & Continue
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            boxShadow: [BoxShadow(color: context.primary.withValues(alpha: 0.35), blurRadius: 16, offset: const Offset(0, 6))],
          ),
          child: ElevatedButton(
            onPressed: _isLoading ? null : _handleVerifyOtp,
            style: ElevatedButton.styleFrom(
              backgroundColor: context.primary,
              foregroundColor: context.onPrimary,
              minimumSize: const Size.fromHeight(54),
              elevation: 0,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            ),
            child: _isLoading
                ? const SizedBox(width: 22, height: 22, child: CircularProgressIndicator(strokeWidth: 2.2, color: Colors.white))
                : Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(_selectedTab == 0 ? 'Verify & Sign In' : 'Verify & Continue', style: const TextStyle(fontSize: 15.5, fontWeight: FontWeight.bold, letterSpacing: 0.3)),
                      const SizedBox(width: 8),
                      const Icon(Icons.arrow_forward_rounded, size: 18),
                    ],
                  ),
          ),
        ),
      ],
    );
  }
}
