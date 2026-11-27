import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/services/app_launcher_service.dart';

class SocialMediaScreen extends StatelessWidget {
  final bool showBackButton;
  final VoidCallback? onBack;

  const SocialMediaScreen({
    super.key,
    this.showBackButton = true,
    this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.bg,
      body: Column(
        children: [
          // ==================== 1. CURVED MAROON HEADER ====================
          _buildHeader(context),

          // ==================== 2. SOCIAL CHANNELS LIST ====================
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
              child: Column(
                children: [
                  // Facebook
                  _buildSocialCard(
                    context,
                    title: 'Facebook',
                    handle: '@sklps · 12.4K followers',
                    iconWidget: Container(
                      width: 52,
                      height: 52,
                      decoration: BoxDecoration(
                        color: context.brandFacebook,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Icon(
                        Icons.facebook,
                        color: context.onPrimary,
                        size: 32,
                      ),
                    ),
                    url: 'https://facebook.com/sklps',
                  ),
                  const SizedBox(height: 14),

                  // Instagram
                  _buildSocialCard(
                    context,
                    title: 'Instagram',
                    handle: '@sklps · 8.1K followers',
                    iconWidget: Container(
                      width: 52,
                      height: 52,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: context.brandInstagramGradient,
                          begin: Alignment.bottomLeft,
                          end: Alignment.topRight,
                        ),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Icon(
                        Icons.camera_alt_rounded,
                        color: context.onPrimary,
                        size: 26,
                      ),
                    ),
                    url: 'https://instagram.com/sklps',
                  ),
                  const SizedBox(height: 14),

                  // YouTube
                  _buildSocialCard(
                    context,
                    title: 'YouTube',
                    handle: 'SKLPS Samaj · 5.6K subscribers',
                    iconWidget: Container(
                      width: 52,
                      height: 52,
                      decoration: BoxDecoration(
                        color: context.brandYouTube,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Icon(
                        Icons.play_arrow_rounded,
                        color: context.onPrimary,
                        size: 32,
                      ),
                    ),
                    url: 'https://youtube.com/@sklps',
                  ),
                  const SizedBox(height: 14),

                  // WhatsApp Channel
                  _buildSocialCard(
                    context,
                    title: 'WhatsApp Channel',
                    handle: 'Official updates · 9.8K members',
                    iconWidget: Container(
                      width: 52,
                      height: 52,
                      decoration: BoxDecoration(
                        color: context.brandWhatsApp,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Icon(
                        Icons.chat_bubble_rounded,
                        color: context.onPrimary,
                        size: 24,
                      ),
                    ),
                    url: 'https://whatsapp.com/channel/sklps',
                  ),
                  const SizedBox(height: 14),

                  // X (Twitter)
                  _buildSocialCard(
                    context,
                    title: 'X (Twitter)',
                    handle: '@sklps · 2.3K followers',
                    iconWidget: Container(
                      width: 52,
                      height: 52,
                      decoration: BoxDecoration(
                        color: context.brandX,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Center(
                        child: Text(
                          '𝕏',
                          style: TextStyle(
                            color: context.onPrimary,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    url: 'https://x.com/sklps',
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ==================== HEADER ====================
  Widget _buildHeader(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: context.primary,
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(28),
          bottomRight: Radius.circular(28),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.12),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 26),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top Bar: Back Button & Title
              Row(
                children: [
                  if (showBackButton)
                    GestureDetector(
                      onTap: onBack ?? () => Navigator.pop(context),
                      child: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.16),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.arrow_back,
                          color: context.onPrimary,
                          size: 20,
                        ),
                      ),
                    )
                  else
                    const SizedBox(width: 40),
                  const SizedBox(width: 12),
                  Text(
                    'Follow Us',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: context.onPrimary,
                      fontFamily: 'serif',
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 18),

              // Subtitle Tagline
              Padding(
                padding: const EdgeInsets.only(left: 4),
                child: Text(
                  'Stay connected with the latest\nannouncements, photos and videos from the\nSamaj.',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: context.onPrimary.withValues(alpha: 0.95),
                    height: 1.35,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ==================== SOCIAL CARD ====================
  Widget _buildSocialCard(
    BuildContext context, {
    required String title,
    required String handle,
    required Widget iconWidget,
    required String url,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: context.card,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: context.border, width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: () {
            AppLauncherService.openWebUrl(
              context,
              url,
              title: '$title ($handle)',
            );
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: Row(
              children: [
                // Platform Icon Container
                iconWidget,
                const SizedBox(width: 14),

                // Channel Info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: context.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        handle,
                        style: TextStyle(
                          fontSize: 13,
                          color: context.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),

                // Trailing Open Link Icon
                Icon(
                  Icons.open_in_new_rounded,
                  size: 20,
                  color: context.textHint,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
