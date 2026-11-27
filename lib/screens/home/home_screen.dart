import 'dart:async';
import 'package:flutter/material.dart';
import '../../core/constants/app_assets.dart';
import '../../core/constants/app_colors.dart';
import '../../core/routes/app_routes.dart';
import '../../core/services/app_launcher_service.dart';
import '../../core/services/session_manager.dart';
import 'event_details_screen.dart';
import 'news_details_screen.dart';

class HomeScreen extends StatefulWidget {
  final ValueChanged<int>? onTabSelected;

  const HomeScreen({super.key, this.onTabSelected});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Curated Upcoming Events
  final List<SamajEventItem> _upcomingEvents = [
    const SamajEventItem(
      id: 'event-garba',
      title: 'Sharad Utsav Garba Night 2024',
      month: 'OCT',
      day: '19',
      time: '7:30 PM – 11:30 PM',
      date: 'Saturday, 19 October 2024',
      location: 'Samaj Vadi, Navrangpura',
      venueAddress: 'Near Gujarat College, Ellisbridge, Ahmedabad, Gujarat 380006',
      organizer: 'Yuva Mandal & Mahila Mandal Committee',
      contactPhone: '+91 98250 88990',
      imageUrl: 'https://images.unsplash.com/photo-1544717305-2782549b5136?auto=format&fit=crop&w=800&q=80',
      description: 'Join us for the most awaited cultural evening of the year! Traditional Dandiya-Raas, live Gujarati orchestra, prizes for best attire, and authentic Kathiyawadi dinner coupons.',
      schedule: [
        {'time': '07:30 PM', 'title': 'Arrival & Aarti of Maa Umiya'},
        {'time': '08:00 PM', 'title': 'Traditional Raas & Dandiya begins'},
        {'time': '09:45 PM', 'title': 'Youth Choreography & Special Performance'},
        {'time': '10:30 PM', 'title': 'Community Dinner & Prize Distribution'},
      ],
    ),
    const SamajEventItem(
      id: 'event-agm',
      title: 'Annual General Meeting 2024',
      month: 'OCT',
      day: '27',
      time: '10:00 AM – 1:00 PM',
      date: 'Sunday, 27 October 2024',
      location: 'Samaj Bhavan, Bhuj',
      venueAddress: 'Main Auditorium, Samaj Bhavan, Near Jubilee Ground, Bhuj - Kutch 370001',
      organizer: 'Karobari Samiti Executive Body',
      contactPhone: '+91 2832 250123',
      imageUrl: 'https://images.unsplash.com/photo-1511578314322-379afb476865?auto=format&fit=crop&w=800&q=80',
      description: 'Presentation of the annual audit report, sanctioning of educational scholarships for 2025, discussion on new girls hostel expansion, and open Q&A with Karobari office bearers.',
      schedule: [
        {'time': '10:00 AM', 'title': 'Welcome Prayer & President Opening Speech'},
        {'time': '10:45 AM', 'title': 'Presentation of Financial Audits & Welfare Accounts'},
        {'time': '11:45 AM', 'title': 'Sanction of 2025 Scholarship & Medical Budgets'},
        {'time': '12:30 PM', 'title': 'Open Member Discussion & Resolutions'},
      ],
    ),
    const SamajEventItem(
      id: 'event-diwali',
      title: 'Diwali Sneh Milan & Family Get-Together',
      month: 'NOV',
      day: '03',
      time: '5:00 PM – 9:00 PM',
      date: 'Sunday, 03 November 2024',
      location: 'Central Ground, Bhuj',
      venueAddress: 'Kutch Leva Patel Convention Ground, Mirzapar Road, Bhuj 370040',
      organizer: 'Central Karobari Body',
      contactPhone: '+91 98251 11223',
      imageUrl: 'https://images.unsplash.com/photo-1576487248805-cf45f6bcc67f?auto=format&fit=crop&w=800&q=80',
      description: 'Annual Diwali Sneh Milan bringing all village mandals and global families together for new year blessings, sweet exchange, and honoring senior citizens.',
      schedule: [
        {'time': '05:00 PM', 'title': 'Nutan Varshabhinandan & Tilak Ceremony'},
        {'time': '06:15 PM', 'title': 'Felicitation of Community Elders & Pioneers'},
        {'time': '07:30 PM', 'title': 'Grand Community Feast (Mahaprasad)'},
      ],
    ),
    const SamajEventItem(
      id: 'event-cricket',
      title: 'Samaj Cricket League 2024 Season 5',
      month: 'NOV',
      day: '16',
      time: '8:00 AM – 6:00 PM',
      date: 'Saturday, 16 November 2024',
      location: 'Sports Complex, Bhuj',
      venueAddress: 'SKLPS Sports Pavilion, Airport Ring Road, Bhuj',
      organizer: 'Yuva Sports Federation',
      contactPhone: '+91 98790 44556',
      imageUrl: 'https://images.unsplash.com/photo-1540747913346-19e32dc3e97e?auto=format&fit=crop&w=800&q=80',
      description: '16 inter-village teams competing for the prestigious SKLPS Trophy. Live streaming on SKLPS YouTube channel with commentary in Gujarati.',
      schedule: [
        {'time': '08:00 AM', 'title': 'Trophy Inauguration & Captains Toss'},
        {'time': '09:00 AM', 'title': 'Group Stage Matches (Round 1 & 2)'},
        {'time': '02:30 PM', 'title': 'Semi-Finals & Final Clash'},
        {'time': '05:30 PM', 'title': 'Presentation Ceremony by Chief Guest'},
      ],
    ),
  ];

  // Slider items (Matching reference design from user's screenshot media_1795076519203_45fb1ed1.jpg)
  final List<Map<String, String>> _sliderItems = [
    {
      'tag': 'YOUTH & SPORTS',
      'title': 'Samaj Cricket League 2024',
      'subtitle': 'Team registrations open now',
      'meta': 'Season 5 · 16 Teams · Trophy Tournament · Live Stream',
      'action': 'Register Team',
      'image': 'https://images.unsplash.com/photo-1540747913346-19e32dc3e97e?auto=format&fit=crop&w=800&q=80',
    },
    {
      'tag': 'COMMUNITY CELEBRATION',
      'title': 'Diwali Sneh Milan 2024',
      'subtitle': 'Register your family by 25 Oct',
      'meta': '2024 · Cultural · Family Gathering · Free Entry',
      'action': 'Explore Event',
      'image': 'https://images.unsplash.com/photo-1576487248805-cf45f6bcc67f?auto=format&fit=crop&w=800&q=80',
    },
    {
      'tag': 'HERITAGE MILESTONE',
      'title': '62nd Sthapana Diwas Mahotsav',
      'subtitle': 'Grand celebration at Samaj Bhavan, Bhuj',
      'meta': 'Heritage · Samaj Bhavan · Bhuj · All Welcome',
      'action': 'View Details',
      'image': 'https://images.unsplash.com/photo-1511578314322-379afb476865?auto=format&fit=crop&w=800&q=80',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.bg,
      body: Column(
        children: [
          // ==================== 1. FIXED TOP APPBAR / HEADER ====================
          // Stays fixed at top, covers mobile notch, does NOT scroll
          _buildFixedHeader(context),

          // ==================== 2. SCROLLABLE BODY CONTENT ====================
          // Hero slider + quick services + events + news + media all scroll together
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(top: 14, bottom: 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Hero Peeking Carousel Slider (Scrolls with all other content)
                  _buildSliderSection(context),

                  const SizedBox(height: 24),

                  // ==================== 3. DAILY UPDATES ====================
                  Padding(padding: const EdgeInsets.symmetric(horizontal: 18.0), child: _buildDailyUpdatesSection(context)),

                  const SizedBox(height: 24),

                  // ==================== 4. UPCOMING EVENTS ====================
                  _buildUpcomingEventsSection(context),

                  const SizedBox(height: 24),

                  // ==================== 5. LATEST NEWS ====================
                  Padding(padding: const EdgeInsets.symmetric(horizontal: 18.0), child: _buildLatestNewsSection(context)),

                  const SizedBox(height: 16),

                  // ==================== 6. MEDIA (IMAGE, VIDEO & MAGAZINE) ====================
                  Padding(padding: const EdgeInsets.symmetric(horizontal: 18.0), child: _buildMediaSection(context)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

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
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // User Info Row: Avatar & Greeting
              Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: context.tertiary, width: 2),
                    ),
                    child: ClipOval(
                      child: Image.network(
                        'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?auto=format&fit=crop&w=400&q=80',
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Icon(Icons.person, color: context.onPrimary, size: 26),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        children: [
                          Text('Namaste ', style: TextStyle(fontSize: 12.5, color: context.onPrimary.withValues(alpha: 0.85))),
                          const Text('🙏', style: TextStyle(fontSize: 12.5)),
                        ],
                      ),
                      const SizedBox(height: 2),
                      ValueListenableBuilder<String>(
                        valueListenable: SessionManager.userNameNotifier,
                        builder: (context, userName, _) {
                          return Text(
                            userName,
                            style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: context.onPrimary, fontFamily: 'serif'),
                          );
                        },
                      ),
                    ],
                  ),
                ],
              ),

              // Official SKLPS Logo Badge on Header
              Container(
                width: 42,
                height: 42,
                padding: const EdgeInsets.all(2.5),
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  border: Border.all(color: context.tertiary, width: 1.5),
                  boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.18), blurRadius: 8, offset: const Offset(0, 2))],
                ),
                child: ClipOval(child: Image.asset(AppAssets.appLogo, fit: BoxFit.contain)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ==================== 2. HERO CARD SLIDER ====================
  Widget _buildSliderSection(BuildContext context) {
    return SamajCardHeroSlider(
      items: _sliderItems,
      onCardTap: (index) {
        final eventIndex = index == 0 ? 3 : (index == 1 ? 2 : 1);
        if (eventIndex < _upcomingEvents.length) {
          Navigator.pushNamed(context, AppRoutes.eventDetails, arguments: _upcomingEvents[eventIndex]);
        }
      },
    );
  }

  Widget _buildDailyUpdatesSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section Header
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Daily updates',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: context.textPrimary, fontFamily: 'serif'),
                ),
                const SizedBox(height: 2),
                Text('Wednesday, 16 October', style: TextStyle(fontSize: 12.5, color: context.textSecondary)),
              ],
            ),
            GestureDetector(
              onTap: () => Navigator.pushNamed(context, AppRoutes.dailyUpdates),
              child: Text(
                'View all',
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: context.primary),
              ),
            ),
          ],
        ),

        const SizedBox(height: 12),

        // List Container Card
        Container(
          decoration: BoxDecoration(
            color: context.card,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: context.border),
            boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 10, offset: const Offset(0, 3))],
          ),
          child: Column(
            children: [
              _buildDailyUpdateItem(
                context,
                icon: Icons.campaign_rounded,
                iconBgColor: context.errorBg,
                iconColor: context.primary,
                category: 'NOTICE',
                time: '9:30 AM',
                title: 'Samaj office closed on Friday for Sharad Purnima',
                showDivider: true,
                onTap: () => _openDailyUpdateModal(
                  context,
                  category: 'OFFICIAL NOTICE',
                  time: '9:30 AM · Oct 2024',
                  title: 'Samaj office closed on Friday for Sharad Purnima',
                  description:
                      'Please note that the central office at Samaj Bhavan, Bhuj and all zonal coordination centers will remain closed this Friday on account of Sharad Purnima celebrations. The emergency welfare and medical support helpline (+91 2832 250123) remains active 24x7 for urgent community assistance.',
                  icon: Icons.campaign_rounded,
                  iconColor: context.primary,
                  iconBgColor: context.errorBg,
                  actionLabel: 'Call Emergency Helpline',
                  onAction: () => AppLauncherService.makePhoneCall(context, '+91 2832 250123', recipientName: 'Samaj Emergency Helpline'),
                ),
              ),
              _buildDailyUpdateItem(
                context,
                icon: Icons.volunteer_activism_rounded,
                iconBgColor: context.successBg,
                iconColor: context.success,
                category: 'SEVA',
                time: '8:15 AM',
                title: 'Blood donation camp — 142 donors registered so far',
                showDivider: true,
                onTap: () => _openDailyUpdateModal(
                  context,
                  category: 'SEVA & AROGYA',
                  time: '8:15 AM · Today',
                  title: 'Blood donation camp — 142 donors registered so far',
                  description:
                      'The mega blood donation drive organized by Yuva Mandal is ongoing at Samaj Vadi, Navrangpura. Over 142 community members have registered. O-ve and B+ve donors are urgently requested to participate. Free health check-up certificates and refreshments are provided.',
                  icon: Icons.volunteer_activism_rounded,
                  iconColor: context.success,
                  iconBgColor: context.successBg,
                  actionLabel: 'Message Seva Coordinator',
                  onAction: () => AppLauncherService.openWhatsApp(context, '+91 98250 88990', message: 'Seva Coordinator'),
                ),
              ),
              _buildDailyUpdateItem(
                context,
                icon: Icons.cake_rounded,
                iconBgColor: context.accentYellowBg,
                iconColor: context.accentYellow,
                category: 'GREETINGS',
                time: 'Today',
                title: '12 members celebrate birthdays today',
                showDivider: false,
                onTap: () => _openDailyUpdateModal(
                  context,
                  category: 'COMMUNITY GREETINGS',
                  time: 'Today',
                  title: '12 members celebrate birthdays today',
                  description:
                      'Heartiest greetings and best wishes to the 12 esteemed community members celebrating their birthdays today! May Maa Umiya bless each member with abundant happiness, good health, and prosperous years ahead from the entire SKLPS family.',
                  icon: Icons.cake_rounded,
                  iconColor: context.accentYellow,
                  iconBgColor: context.accentYellowBg,
                  actionLabel: 'Share Birthday Greetings',
                  onAction: () => AppLauncherService.openWhatsApp(context, '+91 98250 12345', message: 'Samaj Community Circle'),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  void _openDailyUpdateModal(
    BuildContext context, {
    required String category,
    required String time,
    required String title,
    required String description,
    required IconData icon,
    required Color iconColor,
    required Color iconBgColor,
    String? actionLabel,
    VoidCallback? onAction,
  }) {
    showModalBottomSheet(
      context: context,
      backgroundColor: context.card,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (ctx) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(22, 14, 22, 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 38,
                  height: 4,
                  decoration: BoxDecoration(color: context.border, borderRadius: BorderRadius.circular(2)),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(color: iconBgColor, borderRadius: BorderRadius.circular(12)),
                    child: Icon(icon, color: iconColor, size: 24),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          category,
                          style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800, letterSpacing: 0.8, color: iconColor),
                        ),
                        Text(time, style: TextStyle(fontSize: 12, color: context.textSecondary)),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: Icon(Icons.close, color: context.textSecondary),
                    onPressed: () => Navigator.pop(ctx),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text(
                title,
                style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold, fontFamily: 'serif', color: context.textPrimary, height: 1.3),
              ),
              const SizedBox(height: 12),
              Text(description, style: TextStyle(fontSize: 14, color: context.textSecondary, height: 1.5)),
              if (actionLabel != null && onAction != null) ...[
                const SizedBox(height: 22),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: context.primary,
                      foregroundColor: context.onPrimary,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    ),
                    onPressed: () {
                      Navigator.pop(ctx);
                      onAction();
                    },
                    child: Text(actionLabel, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                  ),
                ),
              ],
            ],
          ),
        );
      },
    );
  }

  void _openAllEventsModal(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: context.card,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (ctx) {
        return DraggableScrollableSheet(
          initialChildSize: 0.75,
          maxChildSize: 0.92,
          minChildSize: 0.5,
          expand: false,
          builder: (_, scrollController) {
            return Column(
              children: [
                const SizedBox(height: 12),
                Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(color: context.border, borderRadius: BorderRadius.circular(2)),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'All Upcoming Events',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: context.textPrimary, fontFamily: 'serif'),
                      ),
                      IconButton(
                        icon: Icon(Icons.close, color: context.textSecondary),
                        onPressed: () => Navigator.pop(ctx),
                      ),
                    ],
                  ),
                ),
                const Divider(height: 1),
                Expanded(
                  child: ListView.separated(
                    controller: scrollController,
                    padding: const EdgeInsets.all(16),
                    itemCount: _upcomingEvents.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (_, i) {
                      final ev = _upcomingEvents[i];
                      return Material(
                        type: MaterialType.transparency,
                        child: ListTile(
                          onTap: () {
                            Navigator.pop(ctx);
                            Navigator.pushNamed(context, AppRoutes.eventDetails, arguments: ev);
                          },
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                            side: BorderSide(color: context.border),
                          ),
                          tileColor: context.bg,
                          leading: Container(
                            width: 48,
                            height: 48,
                            decoration: BoxDecoration(color: context.primary.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(10)),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  ev.month,
                                  style: TextStyle(fontSize: 9.5, fontWeight: FontWeight.bold, color: context.primary),
                                ),
                                Text(
                                  ev.day,
                                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: context.textPrimary),
                                ),
                              ],
                            ),
                          ),
                          title: Text(
                            ev.title,
                            style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.bold, color: context.textPrimary),
                          ),
                          subtitle: Text('${ev.time} · ${ev.location}', style: TextStyle(fontSize: 11.5, color: context.textSecondary)),
                          trailing: Icon(Icons.arrow_forward_ios_rounded, size: 14, color: context.textSecondary),
                        ),
                      );
                    },
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _openAllNewsModal(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: context.card,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (ctx) {
        return DraggableScrollableSheet(
          initialChildSize: 0.75,
          maxChildSize: 0.92,
          minChildSize: 0.5,
          expand: false,
          builder: (_, scrollController) {
            return Column(
              children: [
                const SizedBox(height: 12),
                Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(color: context.border, borderRadius: BorderRadius.circular(2)),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'All Samaj News',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: context.textPrimary, fontFamily: 'serif'),
                      ),
                      IconButton(
                        icon: Icon(Icons.close, color: context.textSecondary),
                        onPressed: () => Navigator.pop(ctx),
                      ),
                    ],
                  ),
                ),
                const Divider(height: 1),
                Expanded(
                  child: ListView.separated(
                    controller: scrollController,
                    padding: const EdgeInsets.all(16),
                    itemCount: SamajNewsArticle.defaultArticles.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (_, i) {
                      final article = SamajNewsArticle.defaultArticles[i];
                      return Material(
                        type: MaterialType.transparency,
                        child: ListTile(
                          onTap: () {
                            Navigator.pop(ctx);
                            Navigator.pushNamed(context, AppRoutes.newsDetails, arguments: article);
                          },
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                            side: BorderSide(color: context.border),
                          ),
                          tileColor: context.bg,
                          leading: ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.network(
                              article.imageUrl,
                              width: 52,
                              height: 52,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) => Container(width: 52, height: 52, color: context.primary),
                            ),
                          ),
                          title: Text(
                            article.title,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: context.textPrimary),
                          ),
                          subtitle: Text('${article.category} · ${article.date}', style: TextStyle(fontSize: 11, color: context.tertiary)),
                          trailing: Icon(Icons.arrow_forward_ios_rounded, size: 14, color: context.textSecondary),
                        ),
                      );
                    },
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  Widget _buildDailyUpdateItem(
    BuildContext context, {
    required IconData icon,
    required Color iconBgColor,
    required Color iconColor,
    required String category,
    required String time,
    required String title,
    required bool showDivider,
    required VoidCallback onTap,
  }) {
    return Column(
      children: [
        InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            child: Row(
              children: [
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(color: iconBgColor, borderRadius: BorderRadius.circular(10)),
                  child: Icon(icon, color: iconColor, size: 20),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            category,
                            style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w800, color: iconColor, letterSpacing: 0.5),
                          ),
                          Text(' · $time', style: TextStyle(fontSize: 11, color: context.textSecondary)),
                        ],
                      ),
                      const SizedBox(height: 3),
                      Text(
                        title,
                        style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.w600, color: context.textPrimary, height: 1.25),
                      ),
                    ],
                  ),
                ),
                Icon(Icons.chevron_right_rounded, size: 20, color: context.textSecondary),
              ],
            ),
          ),
        ),
        if (showDivider) Divider(height: 1, thickness: 1, color: context.border, indent: 64),
      ],
    );
  }

  // ==================== 4. UPCOMING EVENTS ====================
  Widget _buildUpcomingEventsSection(BuildContext context) {
    return Column(
      children: [
        // Header
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Upcoming events',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: context.textPrimary, fontFamily: 'serif'),
              ),
              GestureDetector(
                onTap: () => Navigator.pushNamed(context, AppRoutes.eventsList),
                child: Text(
                  'View all',
                  style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: context.primary),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 12),

        // Horizontal Event Cards Scroll
        SizedBox(
          height: 220,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 14),
            itemCount: _upcomingEvents.length,
            itemBuilder: (ctx, idx) {
              final ev = _upcomingEvents[idx];
              return _buildEventCard(context, event: ev, badgeText: idx == 0 ? 'In 3 days' : null);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildEventCard(BuildContext context, {required SamajEventItem event, required String? badgeText}) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, AppRoutes.eventDetails, arguments: event);
      },
      child: Container(
        width: 250,
        margin: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
        decoration: BoxDecoration(
          color: context.card,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: context.border),
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 10, offset: const Offset(0, 3))],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Event Image with Badges
            SizedBox(
              height: 120,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                    child: Image.network(
                      event.imageUrl,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(color: context.primary),
                    ),
                  ),
                  // Date Badge (Top-Left)
                  Positioned(
                    top: 10,
                    left: 10,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: context.card,
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.15), blurRadius: 6, offset: const Offset(0, 2))],
                      ),
                      child: Column(
                        children: [
                          Text(
                            event.month,
                            style: TextStyle(fontSize: 9, fontWeight: FontWeight.w800, color: context.textSecondary),
                          ),
                          Text(
                            event.day,
                            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: context.textPrimary, height: 1.1),
                          ),
                        ],
                      ),
                    ),
                  ),
                  // Relative time badge (e.g. In 3 days)
                  if (badgeText != null)
                    Positioned(
                      top: 10,
                      right: 10,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(color: context.primary, borderRadius: BorderRadius.circular(12)),
                        child: Text(
                          badgeText,
                          style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w700, color: context.onPrimary),
                        ),
                      ),
                    ),
                ],
              ),
            ),

            // Event Info
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    event.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: context.textPrimary),
                  ),
                  const SizedBox(height: 5),
                  Row(
                    children: [
                      Icon(Icons.access_time_rounded, size: 13, color: context.textSecondary),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          event.time,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(fontSize: 11.5, color: context.textSecondary),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 3),
                  Row(
                    children: [
                      Icon(Icons.location_on_outlined, size: 13, color: context.textSecondary),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          event.location,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(fontSize: 11.5, color: context.textSecondary),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ==================== 5. LATEST NEWS ====================
  Widget _buildLatestNewsSection(BuildContext context) {
    final newsArticles = SamajNewsArticle.defaultArticles;
    return Column(
      children: [
        // Header
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Latest news',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: context.textPrimary, fontFamily: 'serif'),
            ),
            GestureDetector(
              onTap: () => Navigator.pushNamed(context, AppRoutes.newsList),
              child: Text(
                'View all',
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: context.primary),
              ),
            ),
          ],
        ),

        const SizedBox(height: 12),

        // News List
        ...newsArticles.map(
          (article) => Padding(
            padding: const EdgeInsets.only(bottom: 12.0),
            child: _buildNewsCard(context, article: article),
          ),
        ),
      ],
    );
  }

  Widget _buildNewsCard(BuildContext context, {required SamajNewsArticle article}) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, AppRoutes.newsDetails, arguments: article);
      },
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: context.card,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: context.border),
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 8, offset: const Offset(0, 2))],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Thumbnail
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: SizedBox(
                width: 84,
                height: 84,
                child: Image.network(
                  article.imageUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(color: context.primary),
                ),
              ),
            ),
            const SizedBox(width: 14),
            // Texts
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        article.category,
                        style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w800, color: context.tertiary, letterSpacing: 0.5),
                      ),
                      Text(' · ${article.date}', style: TextStyle(fontSize: 11, color: context.textSecondary)),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    article.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: context.textPrimary, height: 1.25),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    article.description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 12, color: context.textSecondary, height: 1.3),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ==================== 6. LATEST GALLERY ====================

  // ==================== 6. MEDIA (MAGAZINES, PHOTOS & VIDEOS) ====================
  // Clean icon & gradient based 3-tile collage layout:
  // - No network images used (uses rich vector icons, glowing badges & brand gradients)
  // - Left tall tile: Magazines (Samaj Patrika) -> AppRoutes.magazines
  // - Right top tile: Photos (Photo Gallery) -> AppRoutes.photoGallery
  // - Right bottom tile: Videos (Video Gallery) -> AppRoutes.videos
  Widget _buildMediaSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section Header
        Text(
          'Media',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: context.textPrimary, fontFamily: 'serif'),
        ),

        const SizedBox(height: 12),

        // 3 Media Layout: 1 Tall Left (Magazines) + 2 Stacked Right (Photos & Videos)
        SizedBox(
          height: 228,
          child: Row(
            children: [
              // Left Tall Card: 1. Magazines
              Expanded(flex: 5, child: _buildMagazinesMediaCard(context)),
              const SizedBox(width: 10),

              // Right Column: 2 Stacked Cards (Photos & Videos)
              Expanded(
                flex: 5,
                child: Column(
                  children: [
                    // Right Top Card: 2. Photos
                    Expanded(child: _buildPhotosMediaCard(context)),
                    const SizedBox(height: 10),

                    // Right Bottom Card: 3. Videos
                    Expanded(child: _buildVideosMediaCard(context)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // Left Tall Card: Magazines (Samaj Patrika)
  Widget _buildMagazinesMediaCard(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, AppRoutes.magazines),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              context.primary, // #0E0F4B Deep Navy
              context.primaryDark,
            ],
          ),
          border: Border.all(color: context.tertiary.withValues(alpha: 0.35), width: 1.2),
          boxShadow: [BoxShadow(color: context.primary.withValues(alpha: 0.28), blurRadius: 14, offset: const Offset(0, 6))],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Stack(
            fit: StackFit.expand,
            children: [
              // Decorative background glowing circle
              Positioned(
                top: -30,
                right: -30,
                child: Container(
                  width: 110,
                  height: 110,
                  decoration: BoxDecoration(shape: BoxShape.circle, color: context.tertiary.withValues(alpha: 0.12)),
                ),
              ),

              // Content
              Padding(
                padding: const EdgeInsets.all(15.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Top Row: Tag badge + Arrow icon
                    Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: context.tertiary.withValues(alpha: 0.18),
                        border: Border.all(color: context.tertiary.withValues(alpha: 0.45), width: 1.5),
                      ),
                      child: Icon(Icons.menu_book_rounded, color: context.tertiary, size: 26),
                    ),
                    SizedBox(height: 12),
                    // Center: Glowing Icon Badge
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                          decoration: BoxDecoration(
                            color: context.tertiary,
                            borderRadius: BorderRadius.circular(8),
                            boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.2), blurRadius: 4, offset: const Offset(0, 1))],
                          ),
                          child: Text(
                            'MAGAZINES',
                            style: TextStyle(fontSize: 9.5, fontWeight: FontWeight.w800, color: context.primary, letterSpacing: 0.8),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 12),
                    // Bottom Text Info
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Samaj Patrika',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: context.onPrimary, fontFamily: 'serif', letterSpacing: 0.2),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          '12+ Editions · Kutch Gurjari',
                          style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w500, color: context.onPrimary.withValues(alpha: 0.82)),
                        ),
                      ],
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

  // Right Top Card: Photos (Photo Gallery)
  Widget _buildPhotosMediaCard(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, AppRoutes.photoGallery),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [context.primaryLight, context.primary]),
          border: Border.all(color: context.border.withValues(alpha: 0.35), width: 1),
          boxShadow: [BoxShadow(color: context.primary.withValues(alpha: 0.22), blurRadius: 10, offset: const Offset(0, 4))],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(18),
          child: Stack(
            fit: StackFit.expand,
            children: [
              Positioned(
                bottom: -30,
                right: -30,
                child: Container(
                  width: 70,
                  height: 70,
                  decoration: BoxDecoration(shape: BoxShape.circle, color: context.tertiary.withValues(alpha: 0.12)),
                ),
              ),
              // Content
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Top Row: Tag + Photo Icon
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3.5),
                          decoration: BoxDecoration(color: context.tertiary, borderRadius: BorderRadius.circular(7)),
                          child: Text(
                            'PHOTOS',
                            style: TextStyle(fontSize: 9, fontWeight: FontWeight.w800, color: context.primary, letterSpacing: 0.6),
                          ),
                        ),
                        Container(
                          width: 28,
                          height: 28,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: context.tertiary.withValues(alpha: 0.20),
                            border: Border.all(color: context.tertiary.withValues(alpha: 0.5), width: 1.2),
                          ),
                          child: Icon(Icons.photo_library_rounded, color: context.tertiary, size: 15),
                        ),
                      ],
                    ),

                    // Bottom Text Info
                    Text(
                      'Photo Gallery',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: context.onPrimary, letterSpacing: 0.2),
                    ),

                    Text(
                      '86+ Photo Albums',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: context.onPrimary.withValues(alpha: 0.8)),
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

  // Right Bottom Card: Videos (Video Gallery)
  Widget _buildVideosMediaCard(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, AppRoutes.videos),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [context.primary, context.primaryDark]),
          border: Border.all(color: context.border.withValues(alpha: 0.35), width: 1),
          boxShadow: [BoxShadow(color: context.primary.withValues(alpha: 0.22), blurRadius: 10, offset: const Offset(0, 4))],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(18),
          child: Stack(
            fit: StackFit.expand,
            children: [
              Positioned(
                bottom: -30,
                left: -30,
                child: Container(
                  width: 90,
                  height: 90,
                  decoration: BoxDecoration(shape: BoxShape.circle, color: context.tertiary.withValues(alpha: 0.12)),
                ),
              ),
              // Content
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Top Row: Tag + Play Icon
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3.5),
                          decoration: BoxDecoration(color: context.tertiary, borderRadius: BorderRadius.circular(7)),
                          child: Text(
                            'VIDEOS',
                            style: TextStyle(fontSize: 9, fontWeight: FontWeight.w800, color: context.primary, letterSpacing: 0.6),
                          ),
                        ),
                        Container(
                          width: 28,
                          height: 28,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: context.tertiary.withValues(alpha: 0.20),
                            border: Border.all(color: context.tertiary.withValues(alpha: 0.5), width: 1.2),
                          ),
                          child: Icon(Icons.play_arrow_rounded, color: context.tertiary, size: 16),
                        ),
                      ],
                    ),

                    Text(
                      'Video Gallery',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: context.onPrimary, letterSpacing: 0.2),
                    ),

                    Text(
                      '45+ Community Videos',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: context.onPrimary.withValues(alpha: 0.8)),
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
}

class SamajCardHeroSlider extends StatefulWidget {
  final List<Map<String, String>> items;
  final ValueChanged<int> onCardTap;

  const SamajCardHeroSlider({super.key, required this.items, required this.onCardTap});

  @override
  State<SamajCardHeroSlider> createState() => _SamajCardHeroSliderState();
}

class _SamajCardHeroSliderState extends State<SamajCardHeroSlider> {
  late final PageController _pageController;
  int _currentIndex = 0;
  Timer? _autoTimer;

  static const double _sliderHeight = 215.0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: 0);
    _startAutoPlay();
  }

  @override
  void dispose() {
    _autoTimer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  void _startAutoPlay() {
    _autoTimer?.cancel();
    _autoTimer = Timer.periodic(const Duration(milliseconds: 4500), (timer) {
      if (!mounted || widget.items.isEmpty) return;
      if (_pageController.hasClients) {
        final nextPage = (_currentIndex + 1) % widget.items.length;
        _pageController.animateToPage(nextPage, duration: const Duration(milliseconds: 400), curve: Curves.easeInOutCubic);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    if (widget.items.isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18.0),
      child: SizedBox(
        height: _sliderHeight,
        child: NotificationListener<ScrollNotification>(
          onNotification: (notification) {
            if (notification is ScrollStartNotification) {
              _autoTimer?.cancel();
            } else if (notification is ScrollEndNotification) {
              _startAutoPlay();
            }
            return false;
          },
          child: PageView.builder(
            controller: _pageController,
            onPageChanged: (index) {
              setState(() {
                _currentIndex = index % widget.items.length;
              });
            },
            itemCount: widget.items.length,
            itemBuilder: (context, index) {
              final item = widget.items[index];
              return _buildSliderCard(context, item: item, index: index);
            },
          ),
        ),
      ),
    );
  }

  Widget _buildSliderCard(BuildContext context, {required Map<String, String> item, required int index}) {
    return GestureDetector(
      onTap: () => widget.onCardTap(index),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: context.border.withValues(alpha: 0.25), width: 1),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(22),
          child: Stack(
            fit: StackFit.expand,
            children: [
              // Background Photo Image
              Image.network(
                item['image'] ?? '',
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  color: context.primary,
                  child: Center(child: Icon(Icons.sports_cricket, size: 52, color: context.onPrimary.withValues(alpha: 0.3))),
                ),
              ),

              // Cinematic Dark Gradient Scrim for crisp text contrast
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Colors.black.withValues(alpha: 0.10), Colors.black.withValues(alpha: 0.32), Colors.black.withValues(alpha: 0.88)],
                    stops: const [0.0, 0.45, 1.0],
                  ),
                ),
              ),

              // Top-Left: Amber Pill Category Tag (matching screenshot)
              Positioned(
                top: 16,
                left: 16,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4.5),
                  decoration: BoxDecoration(
                    color: context.tertiary,
                    borderRadius: BorderRadius.circular(7),
                    boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.25), blurRadius: 4, offset: const Offset(0, 1))],
                  ),
                  child: Text(
                    item['tag'] ?? 'FEATURED',
                    style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w800, color: context.primary, letterSpacing: 0.6),
                  ),
                ),
              ),

              // Bottom Content Row: Title & Subtitle on Left, Indicator Dots on Right
              Positioned(
                left: 16,
                right: 16,
                bottom: 16,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    // Bottom-Left: Title and Subtitle with arrow
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            item['title'] ?? '',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 18.5,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                              fontFamily: 'serif',
                              letterSpacing: 0.2,
                              height: 1.2,
                              shadows: [Shadow(color: Colors.black, blurRadius: 6, offset: Offset(0, 1))],
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            '${item['subtitle'] ?? ''} →',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                              color: Colors.white.withValues(alpha: 0.9),
                              shadows: const [Shadow(color: Colors.black54, blurRadius: 4, offset: Offset(0, 1))],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 10),
                    // Bottom-Right: Slide Indicators inside the card (matching screenshot ••—)
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: List.generate(
                        widget.items.length,
                        (dotIdx) => AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          margin: const EdgeInsets.symmetric(horizontal: 2.5),
                          width: _currentIndex == dotIdx ? 18 : 6,
                          height: 6,
                          decoration: BoxDecoration(color: _currentIndex == dotIdx ? Colors.white : Colors.white.withValues(alpha: 0.45), borderRadius: BorderRadius.circular(3)),
                        ),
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
}
