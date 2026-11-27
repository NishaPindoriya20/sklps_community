import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/routes/app_routes.dart';
import '../../core/services/session_manager.dart';
import 'about_samaj_screen.dart';
import 'contact_us_screen.dart';
import 'edit_profile_screen.dart';
import 'social_media_screen.dart';

/// More / Profile Screen.
/// Features:
/// 1. Top AppBar stays FIXED at the top with profile image stacked with the AppBar part:
///    - Profile avatar with golden border & edit pencil badge stacked at bottom-right
///    - Row with avatar: "Namaste 🙏", Name, and "VERIFIED MEMBER" tag
///    - Quick Edit Profile action icon on top-right
/// 2. All personal info removed from the body.
/// 3. Scrollable body with Samaj Hub & Details:
///    - Committees (moved from Home screen)
///    - Global Samaj Chapters (moved from Home screen)
///    - About SKLPS Samaj
///    - Contact Samaj Office
///    - Official Social Media
/// 4. Sign Out button is fixed at the very bottom (NOT in the scroll part).
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String _name = 'Rohan Patel';
  String _mobile = '+91 98250 43145';
  String _email = 'rohan.patel@gmail.com';
  String _dob = '14/08/1994';
  String _gender = 'Male';
  String _occupation = 'Business / Self-employed';
  String _address = 'B-204, Shantivan Residency, Ahmedabad';
  String _nativeVillage = 'Madhapar, Kutch';
  String _avatarUrl = 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?auto=format&fit=crop&w=400&q=80';

  @override
  void initState() {
    super.initState();
    _loadFromSession();
    SessionManager.profileNotifier.addListener(_loadFromSession);
  }

  @override
  void dispose() {
    SessionManager.profileNotifier.removeListener(_loadFromSession);
    super.dispose();
  }

  void _loadFromSession() {
    final p = SessionManager.profile;
    if (mounted) {
      setState(() {
        _name = (p['name'] as String?) ?? _name;
        _mobile = (p['mobile'] as String?) ?? _mobile;
        _email = (p['email'] as String?) ?? _email;
        _dob = (p['dob'] as String?) ?? _dob;
        _gender = (p['gender'] as String?) ?? _gender;
        _occupation = (p['occupation'] as String?) ?? _occupation;
        _address = (p['address'] as String?) ?? _address;
        _nativeVillage = (p['village'] as String?) ?? _nativeVillage;
        _avatarUrl = (p['avatarUrl'] as String?) ?? _avatarUrl;
      });
    }
  }

  void _navigateToEditProfile() async {
    final result = await Navigator.push<Map<String, String>>(
      context,
      MaterialPageRoute(
        builder: (_) => EditProfileScreen(
          initialData: {
            'name': _name,
            'dob': _dob,
            'gender': _gender,
            'occupation': _occupation,
            'mobile': _mobile,
            'email': _email,
            'address': _address,
            'village': _nativeVillage,
            'avatarUrl': _avatarUrl,
          },
        ),
      ),
    );

    if (result != null && mounted) {
      await SessionManager.updateProfile(result);
      _loadFromSession();
    }
  }

  void _confirmLogout() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: context.card,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(
          'Sign Out',
          style: TextStyle(color: context.textPrimary, fontWeight: FontWeight.bold, fontFamily: 'serif'),
        ),
        content: Text('Are you sure you want to sign out from SKLPS?', style: TextStyle(color: context.textSecondary, fontSize: 14)),
        actionsPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        actions: [
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: context.border, width: 1.2),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  ),
                  onPressed: () => Navigator.pop(ctx, false),
                  child: Text(
                    'Cancel',
                    style: TextStyle(color: context.textSecondary, fontWeight: FontWeight.w600, fontSize: 14),
                  ),
                ),
              ),
              SizedBox(width: 10),

              Expanded(
                child: GestureDetector(
                  onTap: () => Navigator.pop(ctx, true),
                  child: Container(
                    decoration: BoxDecoration(color: context.error, borderRadius: BorderRadius.circular(12)),
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 10),
                      child: Center(
                        child: Text(
                          "Logout",
                          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14, color: context.onPrimary),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );

    if (confirmed == true && mounted) {
      await SessionManager.logout();
      if (mounted) {
        Navigator.pushNamedAndRemoveUntil(context, AppRoutes.signIn, (route) => false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.bg,
      body: Column(
        children: [
          // ==================== 1. FIXED TOP APPBAR ====================
          // Stays fixed at the top, covers notch, profile image stacked with AppBar part
          _buildFixedHeader(context),

          // ==================== 2. SCROLLABLE SAMAJ DETAILS ====================
          // Contains all Samaj Hub items (Committees, Global, About, Contact, Social)
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(18, 18, 18, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Modern Elevated Profile Identity Card
                  _buildModernProfileCard(context),

                  const SizedBox(height: 18),

                  // Section Heading
                  Padding(
                    padding: const EdgeInsets.only(left: 4, bottom: 12),
                    child: Text(
                      'Samaj Hub & Details',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: context.textPrimary, fontFamily: 'serif'),
                    ),
                  ),

                  // Samaj Details Card (Committees, Global, About, Contact, Social)
                  _buildSamajDetailsCard(context),
                  const SizedBox(height: 20),
                  _buildLogoutButton(context),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ==================== FIXED APPBAR ====================
  Widget _buildFixedHeader(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: context.primary,
        borderRadius: const BorderRadius.only(bottomLeft: Radius.circular(26), bottomRight: Radius.circular(26)),
        boxShadow: [BoxShadow(color: context.textPrimary.withValues(alpha: 0.16), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 12, 18, 18),
          child: Center(
            child: Text(
              "Settings",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: context.onPrimary, fontFamily: 'serif'),
            ),
          ),
        ),
      ),
    );
  }

  // ==================== MODERN PROFILE IDENTITY CARD ====================
  Widget _buildModernProfileCard(BuildContext context) {
    return GestureDetector(
      onTap: _navigateToEditProfile,
      child: Container(
        decoration: BoxDecoration(
          color: context.card,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: context.primary.withValues(alpha: 0.08), width: 1.2),
          boxShadow: [
            BoxShadow(color: context.primary.withValues(alpha: 0.06), blurRadius: 16, offset: const Offset(0, 4)),
            BoxShadow(color: Colors.black.withValues(alpha: 0.02), blurRadius: 4, offset: const Offset(0, 1)),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(22),
          child: Stack(
            children: [
              // Subtle background decorative watermark glow
              Positioned(
                right: -24,
                top: -24,
                child: Container(
                  width: 90,
                  height: 90,
                  decoration: BoxDecoration(shape: BoxShape.circle, color: context.accentBlueBg.withValues(alpha: 0.6)),
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    // 1. Dual-Ring Avatar with Stacked Floating Edit Badge
                    Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Container(
                          width: 60,
                          height: 60,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [context.tertiary, context.primary]),
                            boxShadow: [BoxShadow(color: context.primary.withValues(alpha: 0.16), blurRadius: 8, offset: const Offset(0, 3))],
                          ),
                          padding: const EdgeInsets.all(2.2),
                          child: Container(
                            decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                            padding: const EdgeInsets.all(1.5),
                            child: ClipOval(
                              child: Image.network(
                                _avatarUrl,
                                fit: BoxFit.cover,
                                errorBuilder: (_, __, ___) => Container(
                                  color: context.inputBg,
                                  child: Icon(Icons.person, color: context.primary, size: 30),
                                ),
                              ),
                            ),
                          ),
                        ),
                        // Floating Edit Pencil Badge
                        // Positioned(
                        //   bottom: -1,
                        //   right: -1,
                        //   child: Container(
                        //     width: 22,
                        //     height: 22,
                        //     decoration: BoxDecoration(
                        //       color: context.primary,
                        //       shape: BoxShape.circle,
                        //       border: Border.all(color: context.card, width: 2),
                        //       boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.2), blurRadius: 4, offset: const Offset(0, 1))],
                        //     ),
                        //     child: Icon(Icons.edit_rounded, color: context.onPrimary, size: 11),
                        //   ),
                        // ),
                      ],
                    ),
                    const SizedBox(width: 14),

                    // 2. User Info Column
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          // Name + Verified Badge Icon
                          Row(
                            children: [
                              Flexible(
                                child: Text(
                                  _name,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: context.textPrimary, fontFamily: 'serif', letterSpacing: 0.2),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 3),

                          // Contact / Village Info
                          Row(
                            children: [
                              Text(
                                _mobile,
                                style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w500, color: context.textSecondary),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(width: 8),

                    // 3. Modern Edit Action Pill Button
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
                      decoration: BoxDecoration(
                        color: context.accentBlueBg,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: context.primary.withValues(alpha: 0.15)),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.edit_outlined, size: 13, color: context.primary),
                          const SizedBox(width: 4),
                          Text(
                            'Edit',
                            style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: context.primary),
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
      ),
    );
  }

  // ==================== SAMAJ DETAILS CARD ====================
  Widget _buildSamajDetailsCard(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: context.card,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: context.border),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 10, offset: const Offset(0, 3))],
      ),
      child: Column(
        children: [
          // 1. Committees (Moved from Home Screen)
          _buildActionTile(
            context,
            icon: Icons.account_tree_outlined,
            title: 'Committees (કારોબારી સમિતિઓ)',
            subtitle: 'Central Executive, Mahila & Yuva Mandals',
            iconBgColor: context.errorBg,
            iconColor: context.primary,
            onTap: () {
              Navigator.pushNamed(context, AppRoutes.committees);
            },
          ),
          Divider(height: 1, color: context.border),

          // 2. Global Samaj Chapters (Moved from Home Screen)
          _buildActionTile(
            context,
            icon: Icons.public_rounded,
            title: 'Global Samaj (વૈશ્વિક સમાજ)',
            subtitle: 'UK, USA, East Africa, Australia Chapters',
            iconBgColor: context.accentYellowBg,
            iconColor: context.accentYellow,
            onTap: () {
              Navigator.pushNamed(context, AppRoutes.globalCommittees);
            },
          ),
          Divider(height: 1, color: context.border),

          // 3. About Samaj
          _buildActionTile(
            context,
            icon: Icons.account_balance_outlined,
            title: 'About SKLPS Samaj (સમાજ પરિચય)',
            subtitle: 'History since 1962, vision & heritage',
            iconBgColor: context.inputBg,
            iconColor: context.primary,
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const AboutSamajScreen(showBackButton: true)));
            },
          ),
          Divider(height: 1, color: context.border),

          // 4. Contact Samaj Office
          _buildActionTile(
            context,
            icon: Icons.headset_mic_outlined,
            title: 'Contact Samaj Office (સંપર્ક)',
            subtitle: 'Helpdesk phone, email & Samaj Bhavan location',
            iconBgColor: context.inputBg,
            iconColor: context.primary,
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const ContactUsScreen(showBackButton: true)));
            },
          ),
          Divider(height: 1, color: context.border),

          // 5. Official Social Media
          _buildActionTile(
            context,
            icon: Icons.share_outlined,
            title: 'Official Social Media (સોશિયલ મીડિયા)',
            subtitle: 'YouTube live, Instagram & WhatsApp updates',
            iconBgColor: context.inputBg,
            iconColor: context.primary,
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const SocialMediaScreen(showBackButton: true)));
            },
          ),
        ],
      ),
    );
  }

  Widget _buildActionTile(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required Color iconBgColor,
    required Color iconColor,
    required VoidCallback onTap,
  }) {
    return Material(
      type: MaterialType.transparency,
      child: ListTile(
        onTap: onTap,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        leading: Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(color: iconBgColor, borderRadius: BorderRadius.circular(12)),
          child: Icon(icon, color: iconColor, size: 22),
        ),
        title: Text(
          title,
          style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.bold, color: context.textPrimary),
        ),
        subtitle: Text(subtitle, style: TextStyle(fontSize: 11.5, color: context.textSecondary)),
        trailing: Icon(Icons.chevron_right_rounded, color: context.textSecondary, size: 22),
      ),
    );
  }

  // ==================== LOGOUT BUTTON ====================
  Widget _buildLogoutButton(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: _confirmLogout,
      icon: Icon(Icons.logout_rounded, size: 18, color: context.error),
      label: Text(
        'Sign Out / સાઇન આઉટ',
        style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: context.error),
      ),
      style: OutlinedButton.styleFrom(
        minimumSize: const Size.fromHeight(50),
        side: BorderSide(color: context.error.withValues(alpha: 0.4), width: 1.2),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    );
  }
}
