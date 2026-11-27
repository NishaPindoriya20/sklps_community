import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/services/app_launcher_service.dart';

class Representative {
  final String name;
  final String designation;
  final String phone;
  final String email;
  final String avatarUrl;

  const Representative({
    required this.name,
    required this.designation,
    required this.phone,
    required this.email,
    required this.avatarUrl,
  });
}

class ContactUsScreen extends StatelessWidget {
  final bool showBackButton;
  final VoidCallback? onBack;

  const ContactUsScreen({
    super.key,
    this.showBackButton = true,
    this.onBack,
  });

  static const List<Representative> representatives = [
    Representative(
      name: 'Ramesh Shah',
      designation: 'President',
      phone: '+91 98250 11111',
      email: 'president@sklps.org',
      avatarUrl:
          'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?auto=format&fit=crop&w=400&q=80',
    ),
    Representative(
      name: 'Priya Mehta',
      designation: 'General Secretary',
      phone: '+91 98250 22222',
      email: 'secretary@sklps.org',
      avatarUrl:
          'https://images.unsplash.com/photo-1544005313-94ddf0286df2?auto=format&fit=crop&w=400&q=80',
    ),
    Representative(
      name: 'Kishore Patel',
      designation: 'Treasurer',
      phone: '+91 98250 33333',
      email: 'treasurer@sklps.org',
      avatarUrl:
          'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?auto=format&fit=crop&w=400&q=80',
    ),
    Representative(
      name: 'Bhavna Patel',
      designation: 'Mahila Mandal Convenor',
      phone: '+91 98250 44444',
      email: 'mahila@sklps.org',
      avatarUrl:
          'https://images.unsplash.com/photo-1573496359142-b8d87734a5a2?auto=format&fit=crop&w=400&q=80',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.bg,
      body: Column(
        children: [
          // ==================== 1. CURVED MAROON HEADER ====================
          _buildHeader(context),

          // ==================== 2. SCROLLABLE BODY ====================
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Samaj Office Card
                  _buildSamajOfficeCard(context),
                  const SizedBox(height: 24),

                  // Representatives Section Title
                  Text(
                    'Representatives',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: context.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Representatives List
                  ...representatives.map(
                    (rep) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: _buildRepresentativeCard(context, rep),
                    ),
                  ),
                  const SizedBox(height: 20),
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
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 22),
          child: Row(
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
                'Contact Us',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: context.onPrimary,
                  fontFamily: 'serif',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ==================== SAMAJ OFFICE CARD ====================
  Widget _buildSamajOfficeCard(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Card Title
          Text(
            'Samaj Office',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              color: context.textPrimary,
            ),
          ),
          const SizedBox(height: 14),

          // Map Placeholder Box
          Container(
            height: 140,
            width: double.infinity,
            decoration: BoxDecoration(
              color: context.accentYellowBg,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: context.tertiary.withValues(alpha: 0.25),
                width: 1,
              ),
            ),
            child: Center(
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Icon(
                    Icons.map_rounded,
                    size: 46,
                    color: context.primary,
                  ),
                  Positioned(
                    top: 10,
                    child: Icon(
                      Icons.location_on_rounded,
                      size: 20,
                      color: context.primary,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 18),

          // Address
          _buildOfficeInfoRow(
            context,
            icon: Icons.location_on,
            text: 'Samaj Bhavan, Station Road, Surat, Gujarat 395003',
          ),
          const SizedBox(height: 12),

          // Phone
          _buildOfficeInfoRow(
            context,
            icon: Icons.phone,
            text: '+91 261 245 6789',
          ),
          const SizedBox(height: 12),

          // Email
          _buildOfficeInfoRow(
            context,
            icon: Icons.email_outlined,
            text: 'info@sklps.org',
          ),
          const SizedBox(height: 12),

          // Working Hours
          _buildOfficeInfoRow(
            context,
            icon: Icons.access_time_rounded,
            text: 'Mon – Sat, 10:00 AM – 6:00 PM',
          ),
          const SizedBox(height: 20),

          // Action Buttons: Call, Email, Map
          Row(
            children: [
              // Call Button
              Expanded(
                child: _buildOfficeActionButton(
                  context,
                  label: 'Call',
                  icon: Icons.phone,
                  bgColor: context.primary,
                  fgColor: context.onPrimary,
                  onTap: () => AppLauncherService.makePhoneCall(
                    context,
                    '+91 261 245 6789',
              
                  ),
                ),
              ),
              const SizedBox(width: 10),

              // Email Button
              Expanded(
                child: _buildOfficeActionButton(
                  context,
                  label: 'Email',
                  icon: Icons.email,
                  bgColor: context.primary,
                  fgColor: context.onPrimary,
                  onTap: () => AppLauncherService.sendEmail(
                    context,
                    'info@sklps.org',
                 
                  ),
                ),
              ),
              const SizedBox(width: 10),

              // Map Button
              Expanded(
                child: _buildOfficeActionButton(
                  context,
                  label: 'Map',
                  icon: Icons.navigation_rounded,
                  bgColor: context.accentYellow,
                  fgColor: context.primaryDark,
                  onTap: () => AppLauncherService.openWebUrl(
                    context,
                    'https://maps.google.com/?q=Samaj+Bhavan+Surat',
                    title: 'Directions to Samaj Bhavan, Surat',
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildOfficeInfoRow(
    BuildContext context, {
    required IconData icon,
    required String text,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          icon,
          size: 18,
          color: context.primary,
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 14,
              color: context.textPrimary,
              height: 1.35,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildOfficeActionButton(
    BuildContext context, {
    required String label,
    required IconData icon,
    required Color bgColor,
    required Color fgColor,
    required VoidCallback onTap,
  }) {
    return SizedBox(
      height: 44,
      child: ElevatedButton.icon(
        onPressed: onTap,
        icon: Icon(icon, size: 16, color: fgColor),
        label: Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: fgColor,
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: bgColor,
          elevation: 0,
          padding: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }

  // ==================== REPRESENTATIVE CARD ====================
  Widget _buildRepresentativeCard(BuildContext context, Representative rep) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: context.card,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: context.border, width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Circular Avatar
          ClipOval(
            child: SizedBox(
              width: 52,
              height: 52,
              child: Image.network(
                rep.avatarUrl,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  color: context.accentYellowBg,
                  child: Icon(
                    Icons.person,
                    size: 28,
                    color: context.primary,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 14),

          // Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  rep.name,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: context.textPrimary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  rep.designation,
                  style: TextStyle(
                    fontSize: 13,
                    color: context.textSecondary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  rep.phone,
                  style: TextStyle(
                    fontSize: 13,
                    color: context.textSecondary,
                  ),
                ),
              ],
            ),
          ),

          // Actions
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Call action
              GestureDetector(
                onTap: () => AppLauncherService.makePhoneCall(
                  context,
                  rep.phone,
                  recipientName: rep.name,
                ),
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: context.accentYellowBg,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.phone,
                    size: 18,
                    color: context.primary,
                  ),
                ),
              ),
              const SizedBox(width: 8),

              // Email action
              GestureDetector(
                onTap: () => AppLauncherService.sendEmail(
                  context,
                  rep.email,
           
                ),
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: context.accentYellowBg,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.email,
                    size: 18,
                    color: context.primary,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _showActionFeedback(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: context.primary,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }
}
