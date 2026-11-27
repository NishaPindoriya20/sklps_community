import 'dart:async';
import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/routes/app_routes.dart';
import '../../core/services/session_manager.dart';

class NumberVerifyScreen extends StatefulWidget {
  final String? initialMobile;
  final String? userName;
  final bool isLoginFlow;
  final Map<String, dynamic>? registrationData;

  const NumberVerifyScreen({
    super.key,
    this.initialMobile,
    this.userName,
    this.isLoginFlow = false,
    this.registrationData,
  });

  @override
  State<NumberVerifyScreen> createState() => _NumberVerifyScreenState();
}

class _NumberVerifyScreenState extends State<NumberVerifyScreen> {
  // 6 digit controllers and focus nodes
  final List<TextEditingController> _otpControllers = List.generate(6, (_) => TextEditingController());
  final List<FocusNode> _focusNodes = List.generate(6, (_) => FocusNode());

  late String _mobileNumber;
  Timer? _timer;
  int _secondsRemaining = 30;
  bool _canResend = false;
  bool _isVerifying = false;

  @override
  void initState() {
    super.initState();
    _mobileNumber = widget.initialMobile ?? '98250 43145';

    // Pre-fill first 4 digits as shown in the design mockup for immediate visual fidelity
    _otpControllers[0].text = '4';
    _otpControllers[1].text = '8';
    _otpControllers[2].text = '2';
    _otpControllers[3].text = '9';

    _startCountdown();
  }

  void _startCountdown() {
    setState(() {
      _secondsRemaining = 30;
      _canResend = false;
    });
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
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
    _timer?.cancel();
    for (final c in _otpControllers) {
      c.dispose();
    }
    for (final f in _focusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  String get _maskedMobileNumber {
    final clean = _mobileNumber.replaceAll(' ', '');
    if (clean.length >= 10) {
      final prefix = clean.substring(0, 5);
      final suffix = clean.substring(clean.length - 2);
      return '+91 $prefix ••• $suffix';
    }
    return '+91 $_mobileNumber';
  }

  void _onOtpChanged(String value, int index) {
    if (value.length == 1) {
      // Advance focus to next box
      if (index < 5) {
        _focusNodes[index + 1].requestFocus();
      } else {
        _focusNodes[index].unfocus();
      }
    } else if (value.isEmpty) {
      // Move back on backspace
      if (index > 0) {
        _focusNodes[index - 1].requestFocus();
      }
    }
  }

  void _editMobileDialog() {
    final editController = TextEditingController(text: _mobileNumber);
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: context.card,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        title: Text(
          'Edit Mobile Number',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: context.textPrimary),
        ),
        content: TextField(
          controller: editController,
          keyboardType: TextInputType.phone,
          style: TextStyle(color: context.textPrimary, fontWeight: FontWeight.w600),
          decoration: InputDecoration(
            prefixText: '+91 ',
            prefixStyle: TextStyle(fontWeight: FontWeight.bold, color: context.textPrimary),
            hintText: 'Enter 10-digit number',
            fillColor: context.inputBg,
            filled: true,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: context.border),
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text('Cancel', style: TextStyle(color: context.textSecondary)),
          ),
          ElevatedButton(
            onPressed: () {
              if (editController.text.trim().isNotEmpty) {
                setState(() {
                  _mobileNumber = editController.text.trim();
                });
                Navigator.pop(ctx);
                _startCountdown();
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('OTP resent to $_mobileNumber'), backgroundColor: context.primary));
              }
            },
            style: ElevatedButton.styleFrom(backgroundColor: context.primary, foregroundColor: context.onPrimary),
            child: const Text('Update & Resend'),
          ),
        ],
      ),
    );
  }

  void _verifyOtp() {
    final otp = _otpControllers.map((c) => c.text).join();
    if (otp.length < 6) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: const Text('Please enter all 6 digits of the OTP code.'), backgroundColor: context.error));
      return;
    }

    setState(() {
      _isVerifying = true;
    });

    // Simulate verification delay
    Future.delayed(const Duration(milliseconds: 700), () async {
      if (!mounted) return;
      setState(() {
        _isVerifying = false;
      });

      // Save user session permanently with full profile if from registration
      if (widget.registrationData != null) {
        await SessionManager.saveFullProfile(widget.registrationData!);
      } else {
        await SessionManager.saveLogin(
          mobile: _mobileNumber,
          name: widget.userName ?? 'Rohan Patel',
        );
      }

      if (!mounted) return;

      // Show success feedback
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: const Text('Mobile verified successfully! Welcome to SKLPS.'),
        backgroundColor: context.success,
      ));

      // Navigate to Home screen and clear navigation stack
      Navigator.pushNamedAndRemoveUntil(context, AppRoutes.home, (route) => false);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.bg,
      body: SafeArea(
        child: Column(
          children: [
            // ==================== TOP APP BAR ====================
            _buildTopAppBar(context),

            // ==================== SCROLLABLE CONTENT ====================
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const SizedBox(height: 24),

                    // Phone & Shield Illustration Badge (Clean Blue Tone)
                    _buildIllustrationBadge(context),

                    const SizedBox(height: 32),

                    // Title
                    Text(
                      'Verify your mobile',
                      style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: context.textPrimary, fontFamily: 'serif'),
                    ),

                    const SizedBox(height: 10),

                    // Subtitle & Mobile Number with Edit link
                    Text('Enter the 6–digit code sent to', style: TextStyle(fontSize: 14, color: context.textSecondary)),
                    const SizedBox(height: 6),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          _maskedMobileNumber,
                          style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: context.textPrimary, letterSpacing: 0.5),
                        ),
                        const SizedBox(width: 8),
                        GestureDetector(
                          onTap: _editMobileDialog,
                          child: Row(
                            children: [
                              Icon(Icons.edit, size: 14, color: context.primary),
                              const SizedBox(width: 3),
                              Text(
                                'Edit',
                                style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.bold, color: context.primary),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 36),

                    // 6 OTP Input Boxes
                    _buildOtpInputs(context),

                    const SizedBox(height: 28),

                    // Resend Timer / Resend Button
                    _buildResendSection(context),

                    const SizedBox(height: 40),

                    // "Get code via call instead" Outlined Button
                    _buildCallButton(context),

                    const SizedBox(height: 14),

                    // "Verify & continue" Primary Action Button
                    _buildVerifyButton(context),

                    const SizedBox(height: 24),

                    // Privacy Note at Bottom
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.lock_outline_rounded, size: 14, color: context.textSecondary),
                        const SizedBox(width: 6),
                        Text('Your number is only shared with the Samaj office', style: TextStyle(fontSize: 12, color: context.textSecondary)),
                      ],
                    ),

                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ==================== TOP APP BAR ====================
  Widget _buildTopAppBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Circular Back Button
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: context.card,
              shape: BoxShape.circle,
              border: Border.all(color: context.border),
              boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 6, offset: const Offset(0, 2))],
            ),
            child: IconButton(icon: const Icon(Icons.arrow_back, size: 20), color: context.textPrimary, onPressed: () => Navigator.pop(context)),
          ),

          // Step 2 of 2 (or Login indicator)
          widget.isLoginFlow
              ? Text(
                  'Member Sign In',
                  style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.bold, color: context.primary),
                )
              : RichText(
                  text: TextSpan(
                    style: TextStyle(fontSize: 14, color: context.textSecondary, fontWeight: FontWeight.w500),
                    children: [
                      const TextSpan(text: 'Step '),
                      TextSpan(
                        text: '2',
                        style: TextStyle(fontWeight: FontWeight.bold, color: context.primary),
                      ),
                      const TextSpan(text: ' of 2'),
                    ],
                  ),
                ),

          // Empty box for alignment symmetry
          const SizedBox(width: 42),
        ],
      ),
    );
  }

  // ==================== ILLUSTRATION BADGE ====================
  Widget _buildIllustrationBadge(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        // Outermost dashed / soft circle
        Container(
          width: 120,
          height: 120,
          decoration: BoxDecoration(
            color: context.accentBlueBg.withValues(alpha: 0.5),
            shape: BoxShape.circle,
            border: Border.all(color: context.primary.withValues(alpha: 0.25), width: 1.5, style: BorderStyle.solid),
          ),
        ),

        // Main Phone Squircle Container (Royal Blue Tone)
        Container(
          width: 82,
          height: 82,
          decoration: BoxDecoration(
            color: context.primary,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [BoxShadow(color: context.primary.withValues(alpha: 0.35), blurRadius: 18, offset: const Offset(0, 8))],
          ),
          child: Center(child: Icon(Icons.phone_android_rounded, color: context.onPrimary, size: 42)),
        ),

        // Bottom-Right Shield Badge
        Positioned(
          bottom: 12,
          right: 12,
          child: Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: context.secondary,
              shape: BoxShape.circle,
              border: Border.all(color: context.card, width: 2.5),
              boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 6, offset: const Offset(0, 2))],
            ),
            child: Center(child: Icon(Icons.shield_rounded, color: context.onSecondary, size: 16)),
          ),
        ),
      ],
    );
  }

  // ==================== 6 OTP INPUT BOXES ====================
  Widget _buildOtpInputs(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(6, (index) {
        final isFilled = _otpControllers[index].text.isNotEmpty;
        final isFocused = _focusNodes[index].hasFocus;

        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 4.5),
          width: 46,
          height: 56,
          decoration: BoxDecoration(
            color: context.card,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: isFocused
                  ? context.primary
                  : isFilled
                  ? context.primary.withValues(alpha: 0.5)
                  : context.border,
              width: isFocused ? 2.0 : 1.2,
            ),
            boxShadow: [if (isFocused) BoxShadow(color: context.primary.withValues(alpha: 0.15), blurRadius: 8, offset: const Offset(0, 2))],
          ),
          child: Center(
            child: TextField(
              controller: _otpControllers[index],
              focusNode: _focusNodes[index],
              keyboardType: TextInputType.number,
              textAlign: TextAlign.center,
              maxLength: 1,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: context.textPrimary, fontFamily: 'serif'),
              decoration: const InputDecoration(counterText: '', border: InputBorder.none, contentPadding: EdgeInsets.zero),
              onChanged: (val) => _onOtpChanged(val, index),
            ),
          ),
        );
      }),
    );
  }

  // ==================== RESEND TIMER / ACTION ====================
  Widget _buildResendSection(BuildContext context) {
    if (_canResend) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("Didn't receive it? ", style: TextStyle(fontSize: 13.5, color: context.textSecondary)),
          GestureDetector(
            onTap: _startCountdown,
            child: Text(
              'Resend OTP',
              style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.bold, color: context.primary, decoration: TextDecoration.underline),
            ),
          ),
        ],
      );
    }

    final formattedSec = _secondsRemaining.toString().padLeft(2, '0');

    return RichText(
      text: TextSpan(
        style: TextStyle(fontSize: 13.5, color: context.textSecondary),
        children: [
          const TextSpan(text: "Didn't receive it? "),
          const TextSpan(text: 'Resend OTP in '),
          TextSpan(
            text: '00:$formattedSec',
            style: TextStyle(fontWeight: FontWeight.bold, color: context.primary),
          ),
        ],
      ),
    );
  }

  // ==================== CALL BUTTON ====================
  Widget _buildCallButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: OutlinedButton(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Calling $_mobileNumber with your verification code...'), backgroundColor: context.primary));
        },
        style: OutlinedButton.styleFrom(
          backgroundColor: context.card,
          foregroundColor: context.textPrimary,
          side: BorderSide(color: context.border, width: 1.2),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          elevation: 0,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.phone, size: 18, color: context.primary),
            const SizedBox(width: 8),
            Text(
              'Get code via call instead',
              style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.w600, color: context.textPrimary),
            ),
          ],
        ),
      ),
    );
  }

  // ==================== VERIFY BUTTON ====================
  Widget _buildVerifyButton(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: context.primary.withValues(alpha: 0.35), blurRadius: 16, offset: const Offset(0, 6))],
      ),
      child: ElevatedButton(
        onPressed: _isVerifying ? null : _verifyOtp,
        style: ElevatedButton.styleFrom(
          backgroundColor: context.primary,
          foregroundColor: context.onPrimary,
          minimumSize: const Size.fromHeight(56),
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          padding: const EdgeInsets.symmetric(horizontal: 24),
        ),
        child: _isVerifying
            ? SizedBox(height: 22, width: 22, child: CircularProgressIndicator(strokeWidth: 2.2, valueColor: AlwaysStoppedAnimation<Color>(context.onPrimary)))
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('Verify & continue', style: TextStyle(fontSize: 16.5, fontWeight: FontWeight.bold, letterSpacing: 0.2)),
                  const SizedBox(width: 10),
                  Icon(Icons.arrow_forward, size: 18, color: context.onPrimary),
                ],
              ),
      ),
    );
  }
}
